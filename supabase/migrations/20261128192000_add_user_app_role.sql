-- Consumer-only account model: regular accounts are users, not students or teachers.
-- Keep the historical enum labels for migration compatibility, but stop assigning them.
alter type public.app_role add value if not exists 'user';
