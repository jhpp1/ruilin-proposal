#!/usr/bin/env bash
# 一键发布：把当前目录推送到 GitHub（Pages 自动构建）
set -e
cd "$(dirname "$0")"
TOKEN=$(cat .git_token)
MSG="${1:-更新提案}"
git add -A
git commit -m "$MSG" >/dev/null 2>&1 || echo "（无改动，无需提交）"
git push "https://x-access-token:${TOKEN}@github.com/jhpp1/ruilin-proposal.git" HEAD:main 2>&1 | sed "s/${TOKEN}/***/g"
echo "已推送：https://jhpp1.github.io/ruilin-proposal/"
