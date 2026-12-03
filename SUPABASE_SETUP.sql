-- Sementes Mamã: banco compartilhado
create extension if not exists pgcrypto;

create table if not exists public.lotes (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create unique index if not exists lotes_codigo_unico
  on public.lotes ((data->>'lote'));

alter table public.lotes enable row level security;

drop policy if exists "Usuários autenticados podem ler lotes" on public.lotes;
create policy "Usuários autenticados podem ler lotes"
  on public.lotes for select to authenticated using (true);

drop policy if exists "Usuários autenticados podem cadastrar lotes" on public.lotes;
create policy "Usuários autenticados podem cadastrar lotes"
  on public.lotes for insert to authenticated with check (true);

drop policy if exists "Usuários autenticados podem editar lotes" on public.lotes;
create policy "Usuários autenticados podem editar lotes"
  on public.lotes for update to authenticated using (true) with check (true);

drop policy if exists "Usuários autenticados podem excluir lotes" on public.lotes;
create policy "Usuários autenticados podem excluir lotes"
  on public.lotes for delete to authenticated using (true);

-- Importa a base histórica original abaixo. A restrição de código único evita duplicidades.
insert into public.lotes (data) values ('{"cultivar": "690 I2X", "lote": "I2660006905001"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "690 I2X", "lote": "I2660006905013"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO700 I2X", "lote": "I2660007002002"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO700 I2X", "lote": "I2665007002019"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "711 I2X", "lote": "I2662571113001"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "711 I2X", "lote": "I2655071113016"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "745 I2X", "lote": "I2657574515003"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "761 I2X", "lote": "I2660076112002"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "761 I2X", "lote": "I2662576112053"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "76KA72", "lote": "I2665076KA9002"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "76KA72", "lote": "I2657576KA9014"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "78KA42", "lote": "I2657578KA3004"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "78KA42", "lote": "I2652578KA3016"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "79K80RSF CE", "lote": "I2662579K33005"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "79K80RSF CE", "lote": "I2662579K33021"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "80IX81RSF I2X", "lote": "I2660080X30004"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "80IX81RSF I2X", "lote": "I2667580X30012"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "80KA72", "lote": "I2657580K11003"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "80KA72", "lote": "I2657580K11047"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "82I78RSF IPRO", "lote": "I2665082I32006"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "84KA92", "lote": "I2660084KA8007"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "84KA92", "lote": "I2652584KA8024"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "85K84 CE", "lote": "I2657585K34001"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "85K84 CE", "lote": "I2657585K34013"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "GNS7901", "lote": "I26625G7917002"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "GNS7901", "lote": "I26625G7917015"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO680 IPRO", "lote": "I2652506804004"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO680 IPRO", "lote": "I2665006804018"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO771 I2X", "lote": "I2657577110005"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO771 I2X", "lote": "I2665077110017"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO780 CE", "lote": "I2655078014006"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO791 CE", "lote": "I2662579118003"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO802 I2X", "lote": "I2670008026009"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO802 I2X", "lote": "I2670008026057"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO821 I2X", "lote": "I2662582119002"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "NEO821 I2X", "lote": "I2662582119010"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "O760 CE", "lote": "I2665007607007"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "O760 CE", "lote": "I2657507607013"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "O790 IPRO", "lote": "I2667507901004"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "O790 IPRO", "lote": "I2667507901064"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "O790 IPRO", "lote": "I2662507901181"}'::jsonb) on conflict do nothing;
insert into public.lotes (data) values ('{"cultivar": "O790 IPRO", "lote": "I2655007901235"}'::jsonb) on conflict do nothing;
