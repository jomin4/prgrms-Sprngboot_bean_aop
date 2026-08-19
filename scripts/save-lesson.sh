#!/usr/bin/env bash
# 단원 진행 자동 저장 스크립트
# 사용법: ./scripts/save-lesson.sh <단원번호> "<제목>"
#   예:  ./scripts/save-lesson.sh 2 "무식하게 직접 생성"
# 커밋 메시지 형식: "N단원: 제목"  (묶음이면 번호에 "2~3" 처럼 전달)
# 하는 일: 변경분 전체 스테이징 -> "N단원: 제목" 커밋 -> origin/main 푸시
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "사용법: ./scripts/save-lesson.sh <단원번호> \"<제목>\"" >&2
  exit 1
fi

NUM="$1"
shift
TITLE="$*"

cd "$(dirname "$0")/.."

git add -A

if git diff --cached --quiet; then
  echo "변경사항이 없어 커밋하지 않습니다."
  exit 0
fi

git commit -q -m "${NUM}단원: ${TITLE}"
git push -q origin main
echo "저장 완료: [${NUM}단원: ${TITLE}] -> origin/main 반영됨"
