-- Árankénti megjegyzés; a fontosnak jelölt kiemelve jelenik meg.
alter table public.billing_prices
  add column if not exists note text check (char_length(note) <= 200),
  add column if not exists note_important boolean not null default false;
