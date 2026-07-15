#!/usr/bin/env bash
# 강의 진행 자동 저장 스크립트
# 사용법: ./scripts/save-lesson.sh <강번호> "<한줄설명>"
#   예:  ./scripts/save-lesson.sh 002 "PersonService + 컨트롤러 2개, new로 직접 생성"
# 하는 일: 변경분 전체 스테이징 -> "NNN - 설명" 커밋 -> origin/main 푸시
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "사용법: ./scripts/save-lesson.sh <강번호> \"<한줄설명>\"" >&2
  exit 1
fi

NUM="$1"
shift
MSG="$*"

cd "$(dirname "$0")/.."

git add -A

if git diff --cached --quiet; then
  echo "변경사항이 없어 커밋하지 않습니다."
  exit 0
fi

git commit -q -m "${NUM} - ${MSG}"
git push -q origin main
echo "저장 완료: [${NUM} - ${MSG}] -> origin/main 반영됨"
