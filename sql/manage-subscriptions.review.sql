-- Allow the existing no-sign-in app to change only subscription status.
begin;
revoke update on public.streaming_services from anon;
grant update (subscribed) on public.streaming_services to anon;
create policy manage_subscription_status on public.streaming_services
  for update to anon using (true) with check (true);
commit;
