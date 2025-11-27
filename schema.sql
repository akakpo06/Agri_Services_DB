-- =====================================
-- Table profiles
-- =====================================
create table if not exists profiles (
    id uuid primary key references auth.users(id),
    full_name text not null,
    phone text,
    role text check (role in ('producer','buyer')) not null,
    region text,
    created_at timestamp with time zone default now()
);

alter table profiles enable row level security;

create policy "Select own profile" on profiles
for select using (id = auth.uid());

create policy "Insert own profile" on profiles
for insert with check (id = auth.uid());

create policy "Update own profile" on profiles
for update using (id = auth.uid());

-- =====================================
-- Table products
-- =====================================
create table if not exists products (
    id bigint generated always as identity primary key,
    producer_id uuid not null references profiles(id) on delete cascade,
    name text not null,
    description text,
    price numeric not null,
    unit text,
    stock integer default 0,
    region text,
    image_url text,
    created_at timestamp with time zone default now()
);

alter table products enable row level security;

create policy "Select products public" on products
for select using (true);

create policy "Insert own product" on products
for insert with check (producer_id = auth.uid());

create policy "Update own product" on products
for update using (producer_id = auth.uid());

create policy "Delete own product" on products
for delete using (producer_id = auth.uid());

-- =====================================
-- Table orders
-- =====================================
create table if not exists orders (
    id bigint generated always as identity primary key,
    buyer_id uuid not null references profiles(id) on delete cascade,
    status text check (status in ('pending','confirmed','delivered')) default 'pending',
    total_amount numeric default 0,
    created_at timestamp with time zone default now()
);

alter table orders enable row level security;

create policy "Select own orders" on orders
for select using (buyer_id = auth.uid());

create policy "Insert order" on orders
for insert with check (buyer_id = auth.uid());

create policy "Update own order" on orders
for update using (buyer_id = auth.uid());

-- =====================================
-- Table order_items
-- =====================================
create table if not exists order_items (
    id bigint generated always as identity primary key,
    order_id bigint not null references orders(id) on delete cascade,
    product_id bigint not null references products(id) on delete cascade,
    quantity integer not null,
    unit_price numeric not null
);

alter table order_items enable row level security;

create policy "Select own order_items" on order_items
for select using (
    order_id in (select id from orders where buyer_id = auth.uid())
);

create policy "Insert order_items" on order_items
for insert with check (
    order_id in (select id from orders where buyer_id = auth.uid())
);

create policy "Update own order_items" on order_items
for update using (
    order_id in (select id from orders where buyer_id = auth.uid())
);
