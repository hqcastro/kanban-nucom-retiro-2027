-- ============================================================================
-- KANBAN NUCOM — RETIRO ESPIRITUAL 2027 (IBCT)
-- Tabela isolada no Supabase (não altera Inscrições, LIGA, CROSS ou Cantina)
-- Cole este código no SQL Editor do Supabase e clique em RUN.
-- ============================================================================

create table if not exists public.nucom_kanban (
  id text primary key,
  dados jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Ativar sincronização em tempo real (Realtime)
alter publication supabase_realtime add table public.nucom_kanban;

-- Liberar acesso para o aplicativo (anon e authenticated)
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.nucom_kanban to anon, authenticated;

alter table public.nucom_kanban enable row level security;

drop policy if exists "Acesso total nucom_kanban" on public.nucom_kanban;
create policy "Acesso total nucom_kanban"
  on public.nucom_kanban
  for all
  to anon, authenticated
  using (true)
  with check (true);

notify pgrst, 'reload schema';
