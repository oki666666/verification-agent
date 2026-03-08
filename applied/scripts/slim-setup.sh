#!/usr/bin/env bash
# slim.sh — ローカル開発用 HTTPS 環境ツール
# https://github.com/kamranahmedse/slim
#
# ⚠️ 注意: 初回 slim start 時に sudo が必要（CA 証明書・/etc/hosts・ポートフォワーディング設定）
# macOS / Linux (amd64 / arm64) のみ対応。Windows は非対応。

set -e

SLIM_VERSION="0.7.4"

echo "==> slim.sh インストール (${SLIM_VERSION})"
echo "    sudo パスワードが求められる場合があります。"
echo ""

# インストール
curl -sL https://slim.sh/install.sh | sh

# インストール確認
echo ""
echo "==> インストール確認"
slim version

echo ""
echo "==> セットアップ状態確認"
slim doctor || true

echo ""
echo "======================================"
echo "✅ インストール完了!"
echo ""
echo "使い方:"
echo "  # ローカルサーバー (localhost:3000) を https://myapp.test に"
echo "  slim start myapp --port 3000"
echo ""
echo "  # 複数サービスを .slim.yaml で管理"
echo "  slim up"
echo ""
echo "  # インターネット公開 (slim.sh アカウント必要)"
echo "  slim login"
echo "  slim share --port 3000 --subdomain demo"
echo "======================================"
