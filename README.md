# 제주 가족여행 일정 앱

2026년 8월 16일~19일 제주 가족여행 일정, 맛집, 비용, 메모와 사진을 관리하는 정적 웹앱입니다.

## GitHub에 올리는 방법

1. GitHub에서 새 저장소를 만듭니다. 예: `jeju-family-trip`
2. 이 폴더의 **내용 전체**를 저장소 최상위에 업로드합니다.
   - 폴더 자체가 아니라 `index.html`, `.github`, `assets` 등이 바로 보이게 올립니다.
3. 저장소에서 **Settings → Pages**로 이동합니다.
4. **Build and deployment → Source**를 `GitHub Actions`로 선택합니다.
5. `Actions` 탭에서 `Deploy to GitHub Pages`가 완료될 때까지 확인합니다.
6. 주소는 보통 아래 형식입니다.
   - `https://깃허브아이디.github.io/저장소이름/`

`main` 브랜치에 파일을 다시 올리거나 수정하면 자동으로 재배포됩니다.

## 주요 파일

- `index.html`: 앱 본체
- `.github/workflows/deploy.yml`: GitHub Pages 자동 배포
- `manifest.webmanifest`, `sw.js`: 휴대폰 홈 화면 설치 및 기본 오프라인 캐시
- `SUPABASE_SETUP.md`: 가족 공동 사진·메모 저장 설정
- `supabase/setup.sql`: Supabase 데이터베이스·사진 저장소 설정

## 저장 방식

- Supabase 미연결: 각 휴대폰 브라우저에 일정·메모·사진이 따로 저장됩니다.
- Supabase 연결: 같은 가족 공동 계정으로 로그인한 기기끼리 일정·메모·사진이 동기화됩니다.
- 브라우저 저장 자료는 브라우저 데이터 삭제 시 사라질 수 있으므로 앱의 `백업 내보내기`를 함께 이용하세요.

## 보안

GitHub에는 Supabase의 **Publishable/anon key만** 사용할 수 있습니다. `secret` 또는 `service_role` 키는 절대로 넣지 마세요. 자세한 설정은 `SUPABASE_SETUP.md`를 확인하세요.
