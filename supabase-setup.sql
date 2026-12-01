create table if not exists public.brand_flavours (
  brand text primary key check (brand in ('Hayati', 'PIXL', 'Higo', 'IVG', 'Elf Bar', 'Crystal')),
  flavours text[] not null default '{}',
  updated_at timestamptz not null default now()
);

alter table public.brand_flavours enable row level security;
grant select on public.brand_flavours to anon, authenticated;
grant insert, update on public.brand_flavours to authenticated;

drop policy if exists "Anyone can read brand flavours" on public.brand_flavours;
create policy "Anyone can read brand flavours"
  on public.brand_flavours for select
  to anon, authenticated
  using (true);

drop policy if exists "AVA admin can insert brand flavours" on public.brand_flavours;
create policy "AVA admin can insert brand flavours"
  on public.brand_flavours for insert
  to authenticated
  with check (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'));

drop policy if exists "AVA admin can update brand flavours" on public.brand_flavours;
create policy "AVA admin can update brand flavours"
  on public.brand_flavours for update
  to authenticated
  using (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'))
  with check (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'));

insert into public.brand_flavours (brand, flavours) values
  ('Hayati', array['Blue Razz Cherry', 'Blue Razz Lemonade', 'Blueberry Raspberry', 'Blueberry Sour Raspberry', 'Cherry Ice', 'Double Apple', 'Grape Berry', 'Grape Mint', 'Lemon & Lime', 'Mr Blue', 'Peach Ice', 'Pink Lemonade', 'Strawberry Ice', 'Strawberry Kiwi', 'Summer Dream', 'Tropical Punch', 'Watermelon Ice']),
  ('PIXL', array['Blue Razz Cherry', 'Blue Razz Lemonade', 'Blueberry Sour Raspberry', 'Cherry Ice', 'Fizzy Cherry', 'Grape Ice', 'Lemon Lime', 'Mr Blue', 'Peach Ice', 'Pink Lemonade', 'Strawberry Kiwi', 'Triple Mango', 'Watermelon Ice']),
  ('Higo', array['Blue Razz Lemonade', 'Blueberry Raspberry', 'Cherry Ice', 'Cola Ice', 'Grape Ice', 'Lemon Lime', 'Mango Ice', 'Mixed Berries', 'Peach Ice', 'Strawberry Kiwi', 'Watermelon Ice']),
  ('IVG', array['Blue Raspberry Ice', 'Blue Sour Raspberry', 'Blueberry Cherry Cranberry', 'Cola Ice', 'Fruit Twist', 'Lemon Lime', 'Mango Ice', 'Mr Blue', 'Pineapple Ice', 'Rainbow', 'Spearmint', 'Strawberry Banana', 'Tropical Fruits', 'Watermelon Ice']),
  ('Elf Bar', array['Apple Peach', 'Banana Ice', 'Blue Razz Lemonade', 'Blueberry', 'Blueberry Sour Raspberry', 'Cotton Candy Ice', 'Grape', 'Kiwi Passionfruit Guava', 'Pineapple Mango Orange', 'Pink Lemonade', 'Strawberry Ice', 'Watermelon']),
  ('Crystal', array['Blue Razz Lemonade', 'Blueberry Pomegranate', 'Cherry Ice', 'Cotton Candy Ice', 'Grape Ice', 'Gummy Bear', 'Kiwi Passionfruit Guava', 'Lemon Lime', 'Menthol', 'Peach Ice', 'Pink Lemonade', 'Strawberry Burst', 'Triple Mango', 'Watermelon Ice'])
on conflict (brand) do nothing;
