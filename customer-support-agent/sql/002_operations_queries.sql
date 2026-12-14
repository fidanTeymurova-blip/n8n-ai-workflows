-- Operator query: investigate cases that stayed at the initial state.
-- Confirm Gmail and n8n execution state before any manual replay; never resend blindly.
select email_id, thread_id, status, created_at, updated_at
from public.email_log
where status = 'received'
  and created_at < now() - interval '15 minutes'
order by created_at asc;

-- Inspect any case where Gmail reported a send failure before deciding whether to retry.
select email_id, thread_id, status, updated_at
from public.email_log
where status = 'send_failed_manual_check'
order by updated_at desc;