-- =====================================================================
-- Diário de Treino — estrutura do banco (Supabase / PostgreSQL)
-- Rode este script UMA vez em: Supabase > SQL Editor > New query > Run
-- =====================================================================

-- 1) Tabela única de registros (atletas, tarefas, sessões, jogos, ciclos, config)
create table if not exists public.registros (
  id          text primary key,
  tipo        text not null check (tipo in ('atleta','tarefa','sessao','jogo','ciclo','config')),
  dados       jsonb not null default '{}'::jsonb,
  atualizado  timestamptz not null default now(),
  autor       uuid default auth.uid()
);
create index if not exists registros_tipo_idx on public.registros (tipo);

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

-- 5) Consulta útil: espaço usado
-- select pg_size_pretty(pg_total_relation_size('public.registros'));
