# root가 아닌 사용자(uid 101)로 실행되는 nginx. 1.30 태그는 보안 패치를 계속 따라간다.
FROM nginxinc/nginx-unprivileged:1.30-alpine-slim

# 파일은 root 소유로 복사되므로 실행 중인 nginx 프로세스는 읽을 수만 있다.
COPY nginx.conf /app/nginx.conf
COPY public/ /app/public/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1:8080/ || exit 1

# 설정 파일을 수정하는 기본 시작 스크립트를 거치지 않고 nginx만 실행한다.
ENTRYPOINT []
CMD ["nginx", "-c", "/app/nginx.conf", "-g", "daemon off;"]
