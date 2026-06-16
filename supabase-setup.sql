create table if not exists public.aprovacoes (
  id uuid primary key default gen_random_uuid(),
  conteudo_id text not null unique,
  conteudo_titulo text not null,
  status text not null check (status in ('pending', 'approved', 'reproved')),
  comentario text default '',
  criado_em timestamptz not null default now()
);

alter table public.aprovacoes enable row level security;

drop policy if exists "Aprovacoes podem ser lidas publicamente" on public.aprovacoes;
create policy "Aprovacoes podem ser lidas publicamente"
on public.aprovacoes for select
using (true);

drop policy if exists "Aprovacoes podem ser criadas publicamente" on public.aprovacoes;
create policy "Aprovacoes podem ser criadas publicamente"
on public.aprovacoes for insert
with check (true);

drop policy if exists "Aprovacoes podem ser atualizadas publicamente" on public.aprovacoes;
create policy "Aprovacoes podem ser atualizadas publicamente"
on public.aprovacoes for update
using (true)
with check (true);

alter publication supabase_realtime add table public.aprovacoes;
