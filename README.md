# Coolify 테스트 앱

Coolify 배포를 확인하기 위한 읽기 전용 웹페이지입니다. nginx가 `public/`의 HTML과 CSS만 보여 줍니다.

## 하지 않는 것

- 서버 코드, 데이터베이스, 로그인, 입력창, 자바스크립트가 없습니다.
- `/`와 `/style.css` 외의 주소는 404로 응답합니다.
- GET과 HEAD가 아닌 요청(POST, PUT, DELETE 등)은 405로 거절합니다.
- root 권한으로 실행하지 않습니다.

## Coolify 설정

| 항목 | 값 |
|---|---|
| Build pack | Dockerfile |
| Base Directory | `/` |
| Dockerfile Location | `/Dockerfile` |
| Ports Exposes | `8080` |
| Port Mappings | 비워 둠 |
| Persistent Storage, 환경 변수 | 추가하지 않음 |

Custom Docker Options에는 아래 한 줄을 넣습니다. 컨테이너 전체를 읽기 전용으로 만들고 불필요한 권한을 제거합니다.

```
--read-only --tmpfs /tmp:rw,noexec,nosuid,size=16m --cap-drop=ALL --security-opt=no-new-privileges:true --pids-limit=64
```

## 관리

새로 발견된 nginx 취약점을 막으려면 가끔 다시 배포해 기본 이미지를 최신으로 유지해야 합니다.
이 저장소는 공개용이므로 비밀번호, 토큰, 개인 정보를 넣지 않습니다.
