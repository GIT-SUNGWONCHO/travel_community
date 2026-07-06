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
