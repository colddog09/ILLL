# 오일추에 기여하기

오일추에 관심을 가져 줘서 고맙다. 버그 제보, 기능 제안, 코드 기여 모두 환영한다.

## 이슈

- 버그를 제보할 때는 재현 순서, 기대한 동작, 실제 동작, 브라우저와 기기 정보를 적어 준다.
- 큰 기능은 PR을 만들기 전에 이슈로 먼저 방향을 이야기한다.

## 개발 환경

빌드 과정이 없는 Vanilla JS 프로젝트다. 서버 기능은 Vercel Serverless Functions(`api/`)로 동작한다.

1. 저장소를 포크하고 클론한다.
2. [Supabase](https://supabase.com) 프로젝트를 만들고 SQL Editor에서 `user-states-schema.sql`, `groups-schema.sql`, `groups-schema-v2.sql`을 차례로 실행한다.
3. Supabase Authentication에서 Google 로그인을 켠다.
4. `.env.example`을 `.env.local`로 복사하고 값을 채운다. Supabase 값만 있어도 기본 기능은 동작한다.
5. `npm i -g vercel` 후 `cd api && npm install && cd ..`, 그리고 `vercel dev`로 실행한다.

## Pull Request

- `main`에서 브랜치를 만들어 작업하고, 하나의 PR에는 하나의 변경만 담는다.
- 커밋 메시지는 `feat:`, `fix:`, `refactor:`, `docs:` 같은 접두어를 쓴다.
- JS나 CSS 파일을 수정하면 `index.html`의 `?v=` 버전과 `sw.js`의 `CACHE_NAME`, `CORE_FILES` 버전을 함께 올린다. 그렇지 않으면 설치된 PWA에 변경이 반영되지 않는다.
- UI를 바꿨다면 변경 전후 스크린샷을 첨부한다.
- API 키, 토큰, `.env.local` 같은 비밀값을 커밋하지 않는다.
- 다른 사람이 저작권을 가진 이미지, 캐릭터, 폰트는 라이선스를 확인할 수 없으면 추가하지 않는다.

## 라이선스

기여한 코드는 이 저장소와 같은 [MIT 라이선스](LICENSE)로 배포된다.
