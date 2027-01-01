-- =====================================================================
-- Diário de Treino — estrutura do banco (Supabase / PostgreSQL)
-- Rode este script UMA vez em: Supabase > SQL Editor > New query > Run
-- =====================================================================

-- 1) Tabela única de registros (atletas, tarefas, sessões, jogos, ciclos, config)
create table if not exists public.registros (
  id          text primary key,
  tipo        text not null,
  dados       jsonb not null default '{}'::jsonb,
  atualizado  timestamptz not null default now(),
  autor       uuid default auth.uid()
);
create index if not exists registros_tipo_idx on public.registros (tipo);
-- versões antigas limitavam os tipos; o sistema agora também guarda lesões, trabalhos, bem-estar, PSE e GPS
alter table public.registros drop constraint if exists registros_tipo_check;

-- 2) Segurança: só usuários logados leem e escrevem
alter table public.registros enable row level security;

drop policy if exists "logados leem"    on public.registros;
drop policy if exists "logados inserem" on public.registros;
drop policy if exists "logados alteram" on public.registros;
drop policy if exists "logados apagam"  on public.registros;

create policy "logados leem"    on public.registros for select to authenticated using (true);
create policy "logados inserem" on public.registros for insert to authenticated with check (true);
create policy "logados alteram" on public.registros for update to authenticated using (true) with check (true);
create policy "logados apagam"  on public.registros for delete to authenticated using (true);

-- 3) Pasta de fotos e vídeos (Storage)
insert into storage.buckets (id, name, public, file_size_limit)
values ('midia', 'midia', true, 52428800)
on conflict (id) do nothing;

drop policy if exists "midia leitura" on storage.objects;
drop policy if exists "midia envio"   on storage.objects;
drop policy if exists "midia exclusao" on storage.objects;

create policy "midia leitura"  on storage.objects for select using (bucket_id = 'midia');
create policy "midia envio"    on storage.objects for insert to authenticated with check (bucket_id = 'midia');
create policy "midia exclusao" on storage.objects for delete to authenticated using (bucket_id = 'midia');

-- 4) Função leve usada pelo "keep-alive" (evita pausa do plano gratuito)
create or replace function public.ping() returns text
language sql security definer set search_path = public
as $$ select 'ok' || (select count(*) from public.registros)::text $$;
grant execute on function public.ping() to anon;

-- 5) Questionário por link (Performance): o atleta responde sem login.
--    O link leva um código (formToken, criado no sistema). Estas duas funções só
--    mostram os nomes do elenco do trabalho atual e gravam bem-estar ou PSE.
create or replace function public.questionario_atletas(p_token text) returns jsonb
language plpgsql security definer set search_path = public as $$
declare cfg jsonb;
begin
  select dados into cfg from registros where tipo = 'config' limit 1;
  if cfg is null or coalesce(cfg->>'formToken','') = '' or cfg->>'formToken' <> p_token then
    raise exception 'link inválido';
  end if;
  return coalesce((select jsonb_agg(jsonb_build_object('id', id,
      'nome', coalesce(nullif(dados->>'apelido',''), dados->>'nome'), 'numero', coalesce(dados->>'numero',''))
      order by coalesce(nullif(dados->>'apelido',''), dados->>'nome'))
    from registros where tipo = 'atleta' and coalesce(dados->>'status','ativo') not in ('inativo')
      and coalesce(dados->>'trab','') = coalesce(cfg->>'trabAtual', dados->>'trab','')), '[]'::jsonb);
end $$;
grant execute on function public.questionario_atletas(text) to anon;

create or replace function public.responder_questionario(p_token text, p_dados jsonb) returns text
language plpgsql security definer set search_path = public as $$
declare cfg jsonb; a jsonb; t text; dia text; rid text; d jsonb;
begin
  select dados into cfg from registros where tipo = 'config' limit 1;
  if cfg is null or coalesce(cfg->>'formToken','') = '' or cfg->>'formToken' <> p_token then
    raise exception 'link inválido';
  end if;
  select dados into a from registros where tipo = 'atleta' and id = p_dados->>'atleta';
  if a is null then raise exception 'atleta não encontrado'; end if;
  t := p_dados->>'tipo'; dia := left(coalesce(p_dados->>'data',''), 10);
  if t not in ('bemestar','pse') or dia !~ '^\d{4}-\d{2}-\d{2}$' then raise exception 'resposta inválida'; end if;
  if t = 'pse' then
    rid := 'ps_' || (p_dados->>'atleta') || '_' || dia;
    d := jsonb_build_object('atleta', p_dados->>'atleta', 'data', dia, 'pse', least(greatest((p_dados->>'pse')::numeric, 0), 10));
  else
    rid := 'be_' || (p_dados->>'atleta') || '_' || dia;
    d := jsonb_build_object('atleta', p_dados->>'atleta', 'data', dia,
      'sono', least(greatest((p_dados->>'sono')::numeric, 0), 10), 'estresse', least(greatest((p_dados->>'estresse')::numeric, 0), 10),
      'cansaco', least(greatest((p_dados->>'cansaco')::numeric, 0), 10), 'dor', least(greatest((p_dados->>'dor')::numeric, 0), 10),
      'local', left(coalesce(p_dados->>'local',''), 200));
  end if;
  d := d || jsonb_build_object('trab', a->>'trab', 'fonte', 'questionário', 'atualizado', now());
  insert into registros (id, tipo, dados, atualizado) values (rid, t, d, now())
    on conflict (id) do update set dados = excluded.dados, atualizado = now();
  return rid;
end $$;
grant execute on function public.responder_questionario(text, jsonb) to anon;

-- 6) Usuários (Ajustes › Usuários): administradores listam quem tem acesso e definem senha
--    para quem esqueceu, sem depender de e-mail. Administradores = lista "admins" nos Ajustes.
create extension if not exists pgcrypto with schema extensions;
create or replace function public.eh_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce((select (dados->'admins') ? lower(coalesce(auth.jwt()->>'email',''))
                   from registros where tipo = 'config' limit 1), false);
$$;
create or replace function public.usuarios_listar() returns jsonb
language plpgsql security definer set search_path = public, auth as $$
begin
  if not public.eh_admin() then raise exception 'sem permissão'; end if;
  return (select coalesce(jsonb_agg(jsonb_build_object('email', email, 'criado', created_at, 'ultimo', last_sign_in_at) order by email), '[]'::jsonb) from auth.users);
end $$;
create or replace function public.usuario_definir_senha(p_email text, p_senha text) returns void
language plpgsql security definer set search_path = public, auth, extensions as $$
begin
  if not public.eh_admin() then raise exception 'sem permissão'; end if;
  if length(coalesce(p_senha,'')) < 8 then raise exception 'a senha precisa de pelo menos 8 caracteres'; end if;
  update auth.users set encrypted_password = extensions.crypt(p_senha, extensions.gen_salt('bf')), updated_at = now()
   where lower(email) = lower(p_email);
  if not found then raise exception 'usuário não encontrado'; end if;
end $$;
revoke execute on function public.usuarios_listar() from anon, public;
revoke execute on function public.usuario_definir_senha(text, text) from anon, public;
grant execute on function public.usuarios_listar() to authenticated;
grant execute on function public.usuario_definir_senha(text, text) to authenticated;

-- 7) Versão deste arquivo (o sistema avisa em Ajustes quando o banco está desatualizado)
create or replace function public.versao_schema() returns int language sql immutable as $$ select 3 $$;
grant execute on function public.versao_schema() to anon, authenticated;

-- 8) Consulta útil: espaço usado
-- select pg_size_pretty(pg_total_relation_size('public.registros'));
