-- LEANON 공용 설정 저장 (2차 관리 암호 해시 등)
-- Supabase SQL Editor 에서 1회 실행
-- 용도: 채용관리(/hire_admin)·매니저실적(/manager) 2차 암호 해시(panel_passcode) 보관
--       암호 원문은 저장하지 않고 SHA-256 해시만 저장됨.

create table if not exists app_config (
  key        text primary key,
  value      text,
  updated_at timestamptz not null default now()
);

alter table app_config enable row level security;

-- 로그인한 직원(authenticated)만 읽기/쓰기
create policy "auth all app_config" on app_config
  for all to authenticated using (true) with check (true);
