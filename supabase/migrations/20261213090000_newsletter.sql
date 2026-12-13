-- Hírlevél: feliratkozók (csak önkéntes hozzájárulással) és kampányok.
-- Mindkét táblát csak a szerver (service role) éri el, kliensről nincs olvasás vagy írás.

create table if not exists public.newsletter_subscribers (
  id uuid primary key default gen_random_uuid(),
  email text not null,
  user_id uuid references auth.users(id) on delete cascade,
  status text not null default 'subscribed'
    check (status in ('subscribed', 'unsubscribed', 'bounced', 'complained')),
  source text not null default 'signup',
  consent_text text,
  consented_at timestamptz,
  unsubscribed_at timestamptz,
  synced_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create unique index if not exists newsletter_subscribers_email_key
  on public.newsletter_subscribers (lower(email));

create table if not exists public.newsletter_campaigns (
  id uuid primary key default gen_random_uuid(),
  subject text not null default '',
  preview_text text not null default '',
  body_md text not null default '',
  status text not null default 'draft'
    check (status in ('draft', 'sending', 'scheduled', 'sent', 'failed')),
  provider text,
  provider_campaign_id text,
  scheduled_at timestamptz,
  sent_at timestamptz,
  recipient_count integer,
  last_test_at timestamptz,
  last_error text,
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.newsletter_subscribers enable row level security;
alter table public.newsletter_campaigns enable row level security;
revoke all on public.newsletter_subscribers from anon, authenticated;
revoke all on public.newsletter_campaigns from anon, authenticated;

-- Feliratkozás a regisztrációnál bepipált (alapból üres) jelölőnégyzet alapján.
-- Csak az e-mail cím megerősítése után kerül be, így a cím valóban a feliratkozóé.
-- Aki korábban leiratkozott, azt nem írja vissza.
create or replace function private.newsletter_opt_in_from_signup()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  begin
    if new.email is not null
       and new.email_confirmed_at is not null
       and (tg_op = 'INSERT' or old.email_confirmed_at is null)
       and coalesce(new.raw_user_meta_data ->> 'newsletter_opt_in', 'false') = 'true' then
      insert into public.newsletter_subscribers (email, user_id, status, source, consent_text, consented_at)
      values (
        lower(new.email),
        new.id,
        'subscribed',
        'signup',
        left(new.raw_user_meta_data ->> 'newsletter_consent_text', 500),
        now()
      )
      on conflict ((lower(email))) do nothing;
    end if;
  exception when others then
    -- A hírlevél soha ne akassza meg a regisztrációt vagy a megerősítést.
    null;
  end;
  return new;
end;
$$;

revoke execute on function private.newsletter_opt_in_from_signup() from public, anon, authenticated;

drop trigger if exists on_auth_user_newsletter_opt_in on auth.users;
create trigger on_auth_user_newsletter_opt_in
  after insert or update of email_confirmed_at on auth.users
  for each row execute function private.newsletter_opt_in_from_signup();
