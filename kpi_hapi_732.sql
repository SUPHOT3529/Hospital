-- .732 HAPI · รันใน Supabase (ส่วนที่ 1 · mpuvzkn) → SQL Editor → Run (รันซ้ำได้ ไม่ลบข้อมูล)
alter table public.pi_records add column if not exists hapi jsonb not null default '{}'::jsonb;
update public.pi_records set old_stage = 'DTPI' where old_stage = 'DTI';
update public.pi_records set new_stage = 'DTPI' where new_stage = 'DTI';
notify pgrst, 'reload schema';
