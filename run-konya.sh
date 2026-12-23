#!/usr/bin/env bash
# 跑一次 AI 試玩（iOS，3 個繁中角色，開發版）。用法：bash run-konya.sh [分支，預設 main]
# 需要先跑過 ./setup.sh，並設好 SOURCE_REPO_TOKEN（見 KONYA.md）。
set -euo pipefail
REF=${1:-main}
gh workflow run agent-testers.yml \
  -f source_repo=aabc8970/konya-app -f ref="$REF" -f app_dir=. \
  -f app_id=com.konya.naninomu -f framework=capacitor \
  -f android_personas=none -f ios_personas=xiaomei,ahming,tingyu \
  -f brief=briefs/konya.md -f build_args="KONYA_DEV=YES KONYA_BETA=YES"
sleep 5
gh run list --workflow agent-testers.yml -L 1
