-- LEANON 서식 — 초상권 사용 동의서 기록
-- Supabase SQL Editor 에서 1회 실행 (이미 portrait 때 실행했다면 생략 가능)

create table if not exists portrait_consents (
  id            uuid primary key default gen_random_uuid(),
  owner_name    text not null,              -- 을(권리자) 본인 성명
  shooter       text,                       -- 촬영자
  user_name     text,                       -- 갑(사용자/상호)
  consent_date  date,                        -- 동의서상 날짜
  sign_owner    text not null,              -- 을 서명 PNG (data URL)
  sign_user     text,                        -- 갑 서명 PNG (data URL)
  memo          text,
  created_by    text,
  created_at    timestamptz not null default now()
);
create index if not exists idx_portrait_created on portrait_consents(created_at desc);

alter table portrait_consents enable row level security;

create policy "auth all portrait_consents" on portrait_consents for all to authenticated using (true) with check (true);
