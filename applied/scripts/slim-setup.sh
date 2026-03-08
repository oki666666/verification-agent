#!/usr/bin/env bash
# slim.sh セットアップスクリプト
# https://slim.sh
# ローカル開発用 HTTPS 環境ツール（ngrok 類似・ローカルドメイン + 公開URL対応）
#
# 使い方:
#   ./slim-setup.sh          # インストールのみ
#   ./slim-setup.sh --doctor # インストール後に環境チェックも実行

set -euo pipefail

SLIM_INSTALL_URL="https://slim.sh/install.sh"

echo "=== slim.sh セットアップ ==="
echo ""

# インストール済みチェック
if command -v slim &>/dev/null; then
  echo "✅ slim は既にインストール済みです: $(slim --version 2>/dev/null || echo 'バージョン不明')"
else
  echo "📦 slim をインストールします（sudo が必要です）..."
  curl -sL "${SLIM_INSTALL_URL}" | sh
  echo "✅ インストール完了"
fi

echo ""

# 環境チェック
if [[ "${1:-}" == "--doctor" ]]; then
  echo "🔍 環境チェックを実行します..."
  slim doctor
fi

echo ""
echo "=== 基本的な使い方 ==="
echo ""
echo "1. ローカルサーバーを起動（例: npm run dev → ポート 3000）"
echo ""
echo "2. HTTPS ローカルドメインでアクセス:"
echo "   slim start myapp --port 3000"
echo "   → https://myapp.test でアクセス可能"
echo ""
echo "3. インターネット公開（無料枠: TTL 最大 1 時間）:"
echo "   slim login"
echo "   slim share --port 3000 --subdomain demo"
echo "   → https://demo.slim.show で公開"
echo ""
echo "4. .slim.yaml で複数サービスを管理:"
echo "   slim up    # 一括起動"
echo "   slim down  # 一括停止"
echo ""
echo "⚠️  注意: 初回 slim start 時に sudo が必要です"
echo "   （/etc/hosts 書き込み・CA 証明書・ポートフォワーディング）"
echo ""
echo "📄 詳細: https://slim.sh"
