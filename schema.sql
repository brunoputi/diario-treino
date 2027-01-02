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
-- projetos novos do Supabase não dão mais permissão automática nas tabelas: libera só para quem está logado
grant select, insert, update, delete on table public.registros to authenticated;
grant select, insert, update, delete on table public.registros to service_role;
revoke all on table public.registros from anon;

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
      'nome', coalesce(nullif(dados->>'apelido',''), dados->>'nome'), 'numero', coalesce(dados->>'numero',''),
      'nomeCompleto', coalesce(dados->>'nome',''), 'posicao', coalesce(dados->>'posicao',''), 'espnId', coalesce(dados->>'espnId',''),
      'foto', case when coalesce(dados->'foto'->>'url','') like 'http%' then dados->'foto'->>'url' else '' end)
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
      'local', left(coalesce(p_dados->>'local',''), 300), 'dores', coalesce(p_dados->'dores','[]'::jsonb),
      'peso', p_dados->'peso', 'obs', left(coalesce(p_dados->>'obs',''), 300),
      'esc', case when (p_dados->>'esc') in ('7','10') then (p_dados->>'esc')::int else null end);
  end if;
  d := d || jsonb_build_object('trab', a->>'trab', 'fonte', 'questionário', 'atualizado', now());
  insert into registros (id, tipo, dados, atualizado) values (rid, t, d, now())
    on conflict (id) do update set dados = excluded.dados, atualizado = now();
  return rid;
end $$;
grant execute on function public.responder_questionario(text, jsonb) to anon;

-- 5b) Suporte fixo: o e-mail do suporte é sempre administrador e não pode ser tirado, bloqueado
--     nem ter a senha trocada por ninguém do cliente. A tabela não é visível pela API (RLS sem políticas).
create table if not exists public.adm_fixo (email text primary key);
alter table public.adm_fixo enable row level security;
revoke all on table public.adm_fixo from anon, authenticated;
insert into public.adm_fixo (email) values ('bpwsportss@gmail.com') on conflict do nothing;
create or replace function public.eh_fixo(p_email text) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from adm_fixo where lower(email) = lower(coalesce(p_email,'')));
$$;
revoke execute on function public.eh_fixo(text) from anon, public;
create or replace function public.config_protege() returns trigger
language plpgsql security definer set search_path = public as $$
declare adm jsonb;
begin
  if tg_op = 'DELETE' then
    if old.tipo = 'config' then raise exception 'a configuração não pode ser apagada'; end if;
    return old;
  end if;
  if new.tipo = 'config' then
    select coalesce(jsonb_agg(distinct x), '[]'::jsonb) into adm from (
      select lower(v) x from jsonb_array_elements_text(
        case when jsonb_typeof(new.dados->'admins') = 'array' then new.dados->'admins' else '[]'::jsonb end) v
      union select lower(email) from adm_fixo) s;
    new.dados := jsonb_set(coalesce(new.dados, '{}'::jsonb), '{admins}', adm);
  end if;
  return new;
end $$;
drop trigger if exists config_protege on public.registros;
create trigger config_protege before insert or update or delete on public.registros
  for each row execute function public.config_protege();
update public.registros set dados = dados where tipo = 'config';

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
  return (select coalesce(jsonb_agg(jsonb_build_object('email', email, 'criado', created_at, 'ultimo', last_sign_in_at,
    'bloqueado', coalesce(banned_until > now(), false), 'fixo', public.eh_fixo(email)) order by email), '[]'::jsonb) from auth.users);
end $$;
create or replace function public.usuario_definir_senha(p_email text, p_senha text) returns void
language plpgsql security definer set search_path = public, auth, extensions as $$
begin
  if not public.eh_admin() then raise exception 'sem permissão'; end if;
  if public.eh_fixo(p_email) and lower(p_email) <> lower(coalesce(auth.jwt()->>'email','')) then raise exception 'o suporte do sistema não pode ser alterado'; end if;
  if length(coalesce(p_senha,'')) < 8 then raise exception 'a senha precisa de pelo menos 8 caracteres'; end if;
  update auth.users set encrypted_password = extensions.crypt(p_senha, extensions.gen_salt('bf')), updated_at = now()
   where lower(email) = lower(p_email);
  if not found then raise exception 'usuário não encontrado'; end if;
end $$;
revoke execute on function public.eh_admin() from anon, public;
grant execute on function public.eh_admin() to authenticated;
revoke execute on function public.usuarios_listar() from anon, public;
revoke execute on function public.usuario_definir_senha(text, text) from anon, public;
grant execute on function public.usuarios_listar() to authenticated;
grant execute on function public.usuario_definir_senha(text, text) to authenticated;

-- 6b) Bloquear e liberar quem entra (Ajustes › Usuários). Quem está bloqueado não consegue entrar nem renovar o acesso.
create or replace function public.usuario_bloquear(p_email text, p_bloq boolean) returns void
language plpgsql security definer set search_path = public, auth as $$
begin
  if not public.eh_admin() then raise exception 'sem permissão'; end if;
  if lower(p_email) = lower(coalesce(auth.jwt()->>'email','')) then raise exception 'você não pode bloquear a si mesmo'; end if;
  if public.eh_fixo(p_email) then raise exception 'o suporte do sistema não pode ser bloqueado'; end if;
  update auth.users set banned_until = case when p_bloq then 'infinity'::timestamptz else null end, updated_at = now()
   where lower(email) = lower(p_email);
  if not found then raise exception 'usuário não encontrado'; end if;
end $$;
revoke execute on function public.usuario_bloquear(text, boolean) from anon, public;
grant execute on function public.usuario_bloquear(text, boolean) to authenticated;

-- 6d) Excluir usuário (Ajustes › Usuários). Só administrador; não exclui a si mesmo nem o suporte.
--     Apaga só o acesso: tudo o que a pessoa lançou (treinos, jogos, registros) continua.
create or replace function public.usuario_excluir(p_email text) returns void
language plpgsql security definer set search_path = public, auth as $$
begin
  if not public.eh_admin() then raise exception 'sem permissão'; end if;
  if lower(p_email) = lower(coalesce(auth.jwt()->>'email','')) then raise exception 'você não pode excluir a si mesmo'; end if;
  if public.eh_fixo(p_email) then raise exception 'o suporte do sistema não pode ser excluído'; end if;
  delete from auth.users where lower(email) = lower(p_email);
  if not found then raise exception 'usuário não encontrado'; end if;
  update public.registros set dados = jsonb_set(dados, '{admins}', coalesce((select jsonb_agg(v) from jsonb_array_elements_text(dados->'admins') v where lower(v) <> lower(p_email)), '[]'::jsonb))
   where tipo = 'config' and jsonb_typeof(dados->'admins') = 'array';
end $$;
revoke execute on function public.usuario_excluir(text) from anon, public;
grant execute on function public.usuario_excluir(text) to authenticated;

-- 6c) Sistema mãe: só tem efeito no Supabase do sistema mãe (onde ficam os registros tipo 'licenca').
--     O site de cada cliente pergunta aqui se está liberado, quais módulos e qual marca usar.
create or replace function public.licenca_status(p_token text, p_versao text default '') returns jsonb
language plpgsql security definer set search_path = public as $$
declare r record; d jsonb; st text; beta jsonb;
begin
  select id, dados into r from registros where tipo = 'licenca' and dados->>'token' = p_token limit 1;
  if r.id is null then return jsonb_build_object('ok', true, 'status', 'desconhecida'); end if;
  d := r.dados;
  st := case when d->>'status' = 'bloqueado' then 'bloqueado'
             when d->>'status' = 'teste' and coalesce(d->>'teste_ate','') <> '' and (d->>'teste_ate')::date < current_date then 'expirado'
             else coalesce(d->>'status','ativo') end;
  select coalesce(dados->'maeBeta','[]'::jsonb) into beta from registros where tipo = 'config' limit 1;
  update registros set dados = dados || jsonb_build_object('visto', now(), 'versao', left(coalesce(p_versao,''), 12)) where id = r.id;
  return jsonb_build_object('ok', st not in ('bloqueado','expirado'), 'status', st, 'ate', d->>'teste_ate',
    'modulos', coalesce(d->'modulos','{}'::jsonb), 'beta', coalesce(beta,'[]'::jsonb), 'marca', coalesce(d->'marca','{}'::jsonb),
    'msg', coalesce(d->>'msg',''), 'contato', coalesce(d->>'contato',''));
end $$;
grant execute on function public.licenca_status(text, text) to anon, authenticated;

-- 7) Versão deste arquivo (o sistema avisa em Ajustes quando o banco está desatualizado)
create or replace function public.versao_schema() returns int language sql immutable set search_path = public as $$ select 7 $$;
grant execute on function public.versao_schema() to anon, authenticated;

-- 8) Consulta útil: espaço usado
-- select pg_size_pretty(pg_total_relation_size('public.registros'));
