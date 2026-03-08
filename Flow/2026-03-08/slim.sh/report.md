# slim.sh 検証レポート — 2026-03-08

## 結論

⚠️ 条件付き採用

## 何ができるか

`slim` は、ローカル開発サーバー（`localhost:PORT`）を `https://myapp.test` という形でアクセスできるようにする CLI ツール。HTTPS 証明書の自動発行・更新、WebSocket / HMR サポート、パスルーティングが含まれており、設定不要で動く。さらに `slim share` コマンドで `https://demo.slim.show` のような公開 URL を即座に発行できる（ngrok 代替）。

## 動作確認結果

**一部成功**

- CLI のインストール（バイナリ取得）: ✅ 成功
- `slim version` / `slim --help` / `slim list`: ✅ 成功
- `slim doctor`: ⚠️ CA 証明書・ポートフォワーディング未設定（コンテナ環境のため）
- `slim start`（実際の HTTPS ドメイン起動）: ❌ sudo + デスクトップ環境が必要で未実施
- `slim share`（インターネット公開）: ❌ `slim login` でアカウント認証が必要で未実施

**コンテナ / CI 環境では完全な動作確認は困難。macOS または sudo 可能な Linux デスクトップ環境で実施推奨。**

## 採用する場合のセットアップ

```bash
# 1. インストール
curl -sL https://slim.sh/install.sh | sh

# 2. セットアップ確認
slim doctor

# 3. アプリを起動（例: localhost:3000 のアプリを https://myapp.test に）
slim start myapp --port 3000
# → ブラウザで https://myapp.test にアクセス可能になる

# 4. インターネット公開（slim.show）したい場合
slim login  # ブラウザで slim.sh アカウント認証
slim share --port 3000 --subdomain demo
# → https://demo.slim.show で公開

# 5. 複数サービスをまとめて管理（.slim.yaml）
cat > .slim.yaml << EOF
services:
  - domain: myapp
    port: 3000
    routes:
      - path: /api
        port: 8080
  - domain: dashboard
    port: 5173
EOF
slim up  # 一括起動
slim down  # 一括停止
```

## 懸念点

- **sudo が必要**: 初回 `slim start` 時に `/etc/hosts` 書き込み・CA 証明書インストール・ポートフォワーディング設定のため sudo が要求される
- **個人プロジェクト**: 著名開発者（Kamran Ahmed）による OSS だが、企業ではなく個人メンテナンス
- **スター数が少ない**: v0.7.4 時点でスター 378。実績は `developer-roadmap` の作者という信頼性で補完
- **slim share は無料枠あり TTL 制限あり**: 無料は最大 1 時間、Pro は無制限
- **macOS 向けの機能が中心**: Linux でも動くが、ドキュメントやデモは macOS 前提が多い

## 参照

- GitHub: https://github.com/kamranahmedse/slim
- 公式サイト: https://slim.sh/
- インストール: `curl -sL https://slim.sh/install.sh | sh`
- Slack スレッド: https://workspace.slack.com/archives/C07SWPXBL7L/p1772971452206029
