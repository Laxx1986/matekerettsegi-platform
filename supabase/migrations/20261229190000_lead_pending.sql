-- Az ingyenes anyagot kérő cím 'pending', amíg a levélben kapott linken le nem tölti. Hírlevelet addig nem kap.
alter table public.newsletter_subscribers drop constraint if exists newsletter_subscribers_status_check;
alter table public.newsletter_subscribers add constraint newsletter_subscribers_status_check
  check (status in ('pending', 'subscribed', 'unsubscribed', 'bounced', 'complained'));
