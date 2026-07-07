#!/bin/bash
# Tripx 세션 시작 훅 — 세션이 열릴 때마다 현재 진행상황을 불러와 컨텍스트에 넣는다.
# 의존성 설치용이 아니라 "이어서 하기" 오리엔테이션용. 웹·로컬 PC 모두에서 동작.
set -uo pipefail

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

echo "=== Tripx 세션 시작 · 현재 진행상황 ==="
echo
echo "[읽는 순서] CLAUDE.md → PROGRESS.md → design-draft/*.html"
echo "이 세션을 이어가기 전에 PROGRESS.md 전체를 먼저 읽어라. 확정된 결정·디자인 톤·말투 규칙이 거기 있다."
echo
echo "── 브랜치 ──"
git branch --show-current 2>/dev/null || echo "(git 아님)"
echo
echo "── 최근 커밋 5개 ──"
git log --oneline -5 2>/dev/null || echo "(커밋 없음)"
echo
echo "── 작업트리 상태 ──"
status="$(git status --short 2>/dev/null)"
echo "${status:-(작업트리 깨끗함)}"
echo
echo "── PROGRESS.md · 다음 할 일 ──"
next="$(sed -n '/^## 다음 할 일/,/^## /p' PROGRESS.md 2>/dev/null | sed '1d;/^## /d')"
echo "${next:-(PROGRESS.md 에서 '다음 할 일' 섹션을 찾지 못함 — 파일을 직접 열어봐라)}"
echo
echo "── 은주 아이디어 · 새 항목 ──"
ideas="$(sed -n '/^## 새 아이디어/,/^## /p' IDEAS.md 2>/dev/null | sed '1d;/^## /d;/^_.*_$/d;/^[[:space:]]*$/d')"
if [ -n "$ideas" ]; then
  echo "$ideas"
  echo "→ 은주가 낸 아이디어다. 검토해서 반영할지 사용자와 정하고, 처리한 항목은 IDEAS.md 의 '처리됨'으로 옮겨라."
else
  echo "(새 아이디어 없음)"
fi
echo
echo "── 화면 미리보기(폰) ──"
echo "폰에서 목업 만져보기: https://raw.githack.com/GIT-SUNGWONCHO/travel_community/main/design-draft/home.html"
echo "(확인창 뜨면 'Open the page'. PC면 design-draft/index.html 더블클릭.)"
echo
echo "── 이 세션을 여는 방식 (Claude 에게) ──"
echo "위 내용으로 사용자에게 2~3줄 간단 요약을 먼저 건네라(브랜치·최근 작업·다음 할 일 핵심)."
echo "그다음 심층 분석(① 개요 ② 구현된 기능 ③ 미완성·문제점 ④ 다음 작업 추천)을 지금 할지 물어봐라."
echo "사용자가 원한다고 답하기 전에는 심층 분석을 시작하지 마라. 말투는 PROGRESS.md 의 Humanize KR 규칙을 따른다."
