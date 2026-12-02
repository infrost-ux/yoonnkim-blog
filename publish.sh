#!/bin/sh
# 윤앤김 블로그 발행 스크립트
# GitHub Pages는 gh-pages 브랜치를 발행 소스로 쓰고 있습니다.
# 그래서 main에 커밋한 뒤 main과 gh-pages 두 곳에 모두 올립니다.
#
# 사용법:  ./publish.sh "글 제목"
set -e
MSG="${1:-글 업데이트}"
cd "$(dirname "$0")"
git add -A
git commit -m "$MSG" || echo "(커밋할 변경 사항 없음)"
git push origin main
git push origin main:gh-pages
echo "완료 — 1~2분 뒤 https://yoonnkim.com 에 반영됩니다."
