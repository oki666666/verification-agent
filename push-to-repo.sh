#!/bin/bash
# oki666666 リポジトリに verification-agent の構成をプッシュする
# 実行前に oki666666 をローカルに clone しておくこと

REPO_DIR="$HOME/path/to/oki666666"  # ← oki666666 のローカルパスに変更

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "→ oki666666 へファイルをコピー中..."

cp "$SCRIPT_DIR/AGENTS.md"   "$REPO_DIR/AGENTS.md"
cp "$SCRIPT_DIR/README.md"   "$REPO_DIR/README.md"

mkdir -p "$REPO_DIR/Flow"
mkdir -p "$REPO_DIR/applied/rules"
mkdir -p "$REPO_DIR/applied/scripts"
mkdir -p "$REPO_DIR/applied/prompts"

cp "$SCRIPT_DIR/Flow/.gitkeep"           "$REPO_DIR/Flow/.gitkeep"
cp "$SCRIPT_DIR/applied/mcp.json"        "$REPO_DIR/applied/mcp.json"
cp "$SCRIPT_DIR/applied/rules/.gitkeep"  "$REPO_DIR/applied/rules/.gitkeep"
cp "$SCRIPT_DIR/applied/scripts/.gitkeep" "$REPO_DIR/applied/scripts/.gitkeep"
cp "$SCRIPT_DIR/applied/prompts/.gitkeep" "$REPO_DIR/applied/prompts/.gitkeep"

echo "→ コミット & プッシュ中..."
cd "$REPO_DIR"
git add .
git commit -m "feat: verification agent の構成を追加"
git push origin main

echo "✅ 完了！"
