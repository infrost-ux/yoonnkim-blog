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

# 웹 글쓰기 화면(write.html)은 두 브랜치에 각각 커밋을 남기기 때문에, 두 브랜치의 커밋 계보가
# 어긋나 있어 단순 푸시가 거절될 때가 있습니다. 그때는 main 내용을 기준으로 gh-pages를 맞추되,
# gh-pages에만 있는 내용(다른 파일 변경)이 있으면 지우지 않고 멈춥니다.
git fetch --quiet origin gh-pages || true
if git diff --quiet HEAD origin/gh-pages; then
  echo "gh-pages: 이미 같은 내용입니다."
elif git push origin main:gh-pages 2>/dev/null; then
  echo "gh-pages: 올렸습니다."
else
  CHANGED_LIST="$(mktemp)"
  git diff --name-only HEAD^ HEAD > "$CHANGED_LIST" 2>/dev/null || true
  OTHERS="$(git diff --name-only HEAD origin/gh-pages | grep -vxF -f "$CHANGED_LIST" || true)"
  rm -f "$CHANGED_LIST"
  if [ -n "$OTHERS" ]; then
    echo "⚠️ gh-pages에 main에 없는 변경이 있어 멈춥니다:"
    echo "$OTHERS"
    echo "   내용을 확인한 뒤 직접 올려 주세요."
    exit 1
  fi
  echo "gh-pages의 커밋 계보가 달라 main 내용으로 맞춥니다 (--force-with-lease)."
  git push --force-with-lease origin main:gh-pages
fi
echo "완료 — 1~2분 뒤 https://yoonnkim.com 에 반영됩니다."
