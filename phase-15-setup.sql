-- LTL Phase 15 migration
-- Run once in Supabase SQL Editor after Phase 14.

-- Message edit permissions: only the original sender can edit their own message.
drop policy if exists "Senders can edit own direct messages" on public.ltl_direct_messages;
create policy "Senders can edit own direct messages" on public.ltl_direct_messages
for update to authenticated
using (sender_id = auth.uid())
with check (sender_id = auth.uid());

drop policy if exists "Senders can edit own group messages" on public.ltl_group_messages;
create policy "Senders can edit own group messages" on public.ltl_group_messages
for update to authenticated
using (sender_id = auth.uid() and public.ltl_is_group_member(group_id))
with check (sender_id = auth.uid() and public.ltl_is_group_member(group_id));

-- Ensure direct-message deletion is limited to the sender.
drop policy if exists "Senders can delete own direct messages" on public.ltl_direct_messages;
create policy "Senders can delete own direct messages" on public.ltl_direct_messages
for delete to authenticated using (sender_id = auth.uid());

-- Premium entitlements. Payment backend (service role / verified webhook) should write rows.
create table if not exists public.ltl_user_entitlements (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  product_type text not null check (product_type in ('membership','all_access','course')),
  product_id text,
  status text not null default 'active' check (status in ('active','expired','cancelled','refunded')),
  starts_at timestamptz not null default now(),
  expires_at timestamptz,
  created_at timestamptz not null default now()
);
create index if not exists ltl_user_entitlements_user_status_idx
on public.ltl_user_entitlements(user_id,status,expires_at);
alter table public.ltl_user_entitlements enable row level security;
drop policy if exists "Users can read own entitlements" on public.ltl_user_entitlements;
create policy "Users can read own entitlements" on public.ltl_user_entitlements
for select to authenticated using (user_id = auth.uid());
revoke insert, update, delete on public.ltl_user_entitlements from anon, authenticated;
grant select on public.ltl_user_entitlements to authenticated;
