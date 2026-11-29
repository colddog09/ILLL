# 오일추 — 오늘 일정 추천해줘~~ 🗓️

> 할일을 추가하고 드래그해서 날짜에 배치하는 일정 관리 웹앱

🔗 **[o1chu.my](https://o1chu.my)**

![PWA](https://img.shields.io/badge/PWA-supported-6c63ff?style=flat-square)
![Vercel](https://img.shields.io/badge/Deployed-Vercel-000?style=flat-square&logo=vercel)
![Supabase](https://img.shields.io/badge/DB-Supabase-3ECF8E?style=flat-square&logo=supabase)
![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)

---

## 주요 기능

| 기능 | 설명 |
|------|------|
| 🔐 Google 로그인 | Supabase Auth — 기기 간 자동 동기화 |
| 📦 할일 풀 | 할일을 등록해두고 언제든 날짜에 배치 |
| 🗓️ 드래그 앤 드롭 | 할일 카드를 날짜 칸으로 드래그해서 배치 |
| ✅ 완료 처리 | O 버튼으로 완료 표시 및 진행률 시각화 |
| ⏳ 자동 반환 | 미완료 항목을 다음 날로 자동 이동 |
| 📝 날짜 메모 | 날짜별 자유 메모 |
| ▦ 모바일 시간표 | 요일·시간·장소별 수업 시간표 작성 및 기기 간 동기화 |
| 👥 그룹 일정 공유 | 초대 코드로 그룹 생성·참여, 공지 일정을 내 리스트로 가져오기 |
| 🗓️ Google Calendar 연동 | 로그인 시 캘린더 영구 연동 (refresh token 기반) |
| ⏰ D-Day 카운터 | 상단 고정 D-Day 표시, 설정에서 날짜 변경 가능 |
| 🔗 링크 모음 | 자주 쓰는 링크 등록 및 빠른 접근 |
| 🔔 푸시 알림 | 매일 오전 알림 (PWA 설치 시) |
| 🎨 테마 변경 | 보라·블루·그린·다크·리퀴드 글라스·젤리·스타레일 |
| 📱 PWA | 홈 화면에 설치해 네이티브 앱처럼 사용 |

---

## 사용 방법

**할일 추가**
1. 상단 입력창에 할일 입력 → 엔터
2. 할일 풀(가로 스크롤)에 카드로 추가됨

**일정 배치**
- 드래그 앤 드롭: 카드를 날짜 칸으로 드래그
- 더블클릭 / 더블탭: 오늘 날짜에 즉시 배치

**일정 제거 / 삭제**
- 배치된 일정 더블클릭 → 풀로 반환
- 드래그 → 🗑️ 휴지통 → 완전 삭제

**그룹 일정 공유**
- 하단 탭바 👥 또는 헤더 그룹 버튼으로 진입
- `+` 버튼으로 그룹 만들기 / 초대 코드로 참여
- 공지된 일정을 `+ 내 리스트` 버튼으로 가져오기
- 그룹장: ⚙️ 버튼으로 이름 변경·멤버 권한·그룹 삭제

---

## 기술 스택

- **Frontend**: HTML · CSS · Vanilla JS (빌드 없음)
- **Auth / DB**: [Supabase](https://supabase.com) (Google OAuth + PostgreSQL)
- **Calendar**: Google Calendar API (GIS + server-side refresh token)
- **Push**: Web Push API + Vercel Serverless Functions
- **Hosting**: [Vercel](https://vercel.com)
- **PWA**: Web App Manifest + Service Worker

---

## 로컬에서 실행하기

1. [Supabase](https://supabase.com) 프로젝트를 만들고 SQL Editor에서 `user-states-schema.sql`, `groups-schema.sql`, `groups-schema-v2.sql`을 실행
2. Supabase Authentication에서 Google 로그인 활성화
3. `.env.example`을 `.env.local`로 복사하고 값 입력 (Supabase 값만 있어도 기본 기능 동작)
4. 실행

```bash
npm i -g vercel
cd api && npm install && cd ..
vercel dev
```

---

## 파일 구조

```
ILLL/
├── index.html            # 메인 앱 UI
├── landing.html          # 랜딩 페이지
├── homepage.html         # 소개 페이지
├── shop.html             # 테마 상점
├── css/                  # 기능별 스타일 (01~07)
├── state.js              # 상태 관리 + Supabase 연동
├── auth.js               # Supabase 인증 + 로그인 UI
├── render.js             # 렌더링
├── events.js             # 이벤트 핸들러
├── drag.js               # 드래그 앤 드롭
├── modals.js             # 모달 UI (설정, 테마, D-Day 등)
├── groups-*.js           # 그룹 일정 공유 (core, members, announce, chat)
├── timetable.js          # 모바일 시간표 탭
├── deadline.js           # 기한 설정 UI
├── push.js               # 푸시 알림
├── utils.js              # 공통 유틸리티
├── supabase.js           # @supabase/supabase-js UMD 번들 (MIT)
├── sw.js                 # Service Worker
├── manifest.json         # PWA 설정
├── gcal/gcal.js          # Google Calendar 연동
├── suhaeng/              # 수행평가 관리 서브 앱
├── electron/             # 데스크톱 앱 래퍼
├── api/                  # Vercel Serverless Functions
├── user-states-schema.sql
├── groups-schema.sql
├── groups-schema-v2.sql  # 그룹 댓글
└── .env.example          # 환경변수 목록
```

---

## 기여하기

버그 제보, 기능 제안, Pull Request 모두 환영합니다. 시작하기 전에 [CONTRIBUTING.md](CONTRIBUTING.md)를 읽어 주세요.

---

## 라이선스

[MIT License](LICENSE) © 2025-2026 colddog09

`supabase.js`는 [supabase-js](https://github.com/supabase/supabase-js)(MIT)의 번들이며, 사용한 외부 라이브러리 목록은 [license.html](license.html)에 있습니다.
일부 테마 이름에 쓰인 작품명과 캐릭터명은 각 권리자의 상표이며, 이 프로젝트는 해당 권리자와 관련이 없습니다.
