-- 사용자 일정 데이터 테이블 (user_states)
-- 코드(api/state.js, auth.js, api/gcal-*.js)에서 사용하는 컬럼을 기준으로 작성했다.
-- 그룹 기능 테이블은 groups-schema.sql, groups-schema-v2.sql을 실행한다.

create table if not exists public.user_states (
  user_id            uuid primary key references auth.users(id) on delete cascade,
  data_enc           text,                       -- 서버에서 AES-GCM으로 암호화한 상태 데이터
  pool               jsonb default '[]'::jsonb,  -- 구버전 평문 데이터 (마이그레이션 호환)
  schedule           jsonb default '{}'::jsonb,
  links              jsonb default '[]'::jsonb,
  gcal_refresh_token text,
  updated_at         timestamptz default now()
);

alter table public.user_states enable row level security;

create policy "user_states: 본인 행만 조회"
  on public.user_states for select using (auth.uid() = user_id);
create policy "user_states: 본인 행만 추가"
  on public.user_states for insert with check (auth.uid() = user_id);
create policy "user_states: 본인 행만 수정"
  on public.user_states for update using (auth.uid() = user_id);
