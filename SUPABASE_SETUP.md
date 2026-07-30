# Supabase 가족공유 설정

가족이 서로 다른 휴대폰에서 같은 일정·메모·사진을 보려면 한 번 설정합니다.

## 1. 프로젝트 만들기

1. Supabase에서 새 프로젝트를 만듭니다.
2. **SQL Editor**를 열고 `supabase/setup.sql` 전체를 실행합니다.
3. **Authentication → URL Configuration**에서 다음을 설정합니다.
   - Site URL: `https://깃허브아이디.github.io/저장소이름/`
   - Redirect URLs에도 같은 주소 추가
4. **Project Settings → API Keys**에서 다음 두 값만 확인합니다.
   - Project URL
   - Publishable key 또는 legacy anon key

## 2. 앱 연결

1. 배포된 제주여행 앱을 엽니다.
2. `가족공유` 탭에서 Project URL과 Publishable key를 입력합니다.
3. 가족 공동 이메일과 비밀번호를 정합니다.
4. 한 사람이 `공유방 처음 만들기`를 누르고 이메일 확인을 완료합니다.
5. 나머지 가족은 같은 이메일·비밀번호로 `공유방 로그인`을 누릅니다.

## 보안 주의

- 브라우저 앱에는 **Publishable key 또는 anon key만** 사용합니다.
- `sb_secret_...` 또는 `service_role` 키는 절대 HTML, GitHub 저장소, 메신저에 넣지 마세요.
- 이 프로젝트는 RLS 정책으로 로그인한 가족 공동 계정의 자료만 접근하도록 설정됩니다.
- GitHub 저장소가 공개되어도 Publishable key 자체는 공개용 키이지만, RLS를 끄면 자료가 노출될 수 있으므로 RLS를 유지하세요.
