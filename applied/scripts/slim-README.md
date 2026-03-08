# slim.sh

> ローカル開発用 HTTPS 環境ツール — `localhost:3000` を `https://myapp.test` にマップ

- 公式サイト: https://slim.sh
- 採用判定: ⚠️ 条件付き採用（sudo 権限が必要な点に注意）
- 対応 OS: macOS / Linux（Windows 非対応）

---

## セットアップ

```bash
# インストール
bash applied/scripts/slim-setup.sh

# インストール + 環境チェック
bash applied/scripts/slim-setup.sh --doctor
```

## 基本的な使い方

```bash
# 1. ローカルサーバーを起動
npm run dev  # → ポート 3000

# 2. HTTPS ローカルドメインでアクセス
slim start myapp --port 3000
# → https://myapp.test でアクセス可能（初回は sudo が必要）

# 3. インターネット公開（無料: TTL 最大 1 時間）
slim login
slim share --port 3000 --subdomain demo
# → https://demo.slim.show で公開
```

## 複数サービスの管理（.slim.yaml）

```bash
# テンプレートをプロジェクトにコピー
cp applied/scripts/slim.yaml.example /path/to/your-project/.slim.yaml

# 一括起動 / 停止
slim up
slim down
```

## 注意事項

- 初回 `slim start` 時に `sudo` が必要（`/etc/hosts` 書き込み・CA 証明書インストール・ポートフォワーディング）
- `slim share` の無料枠は TTL 最大 1 時間
- Cursor の再起動は不要

---

_Slack スレッド参照: #times-oki (2026-03-08)_
