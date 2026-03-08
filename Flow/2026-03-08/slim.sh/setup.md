# slim.sh セットアップ手順 — 2026-03-08

## インストール

### 方法1: インストールスクリプト（推奨）

```bash
curl -sL https://slim.sh/install.sh | sh
```

- バイナリは `/usr/local/bin/slim` にインストールされる
- sudo が必要（インストール先が `/usr/local/bin` のため）
- macOS / Linux の amd64 / arm64 に対応

### 方法2: ソースからビルド

```bash
git clone https://github.com/kamranahmedse/slim
cd slim
go build -o slim .
# sudo mv slim /usr/local/bin/
```

- Go 1.25 以上が必要

### このリポジトリでの検証インストール結果

```
Installing slim 0.7.4 (linux/amd64)...
```

sudo なしで実行したため `/usr/local/bin` へのコピーは失敗したが、
バイナリは `/tmp/slim` に展開されており `~/bin/slim` にコピーして動作確認済み。

## 初回セットアップ

インストール後、`slim start` を初回実行すると自動で以下が行われる:

1. ローカル CA 証明書の生成
2. CA をシステムトラストストアに追加（sudo 要求）
3. `/etc/hosts` への `.test` ドメイン追加（sudo 要求）
4. ポート 80/443 のフォワーディング設定（sudo 要求）

```bash
# 動作確認コマンド
slim doctor
```

## 設定ファイル（.slim.yaml）

チームで共有する場合はプロジェクトルートに `.slim.yaml` を作成:

```yaml
services:
  - domain: myapp
    port: 3000
    routes:
      - path: /api
        port: 8080
  - domain: dashboard
    port: 5173
log_mode: minimal
```

## 必要な環境変数・APIキー

- ローカル HTTPS ドメイン機能: **不要**（APIキー不要）
- `slim share`（インターネット公開）: slim.sh アカウントが必要
  - `slim login` でブラウザ認証 → トークンが `~/.slim/` に保存される

## インストール確認

```bash
slim version
# → slim 0.7.4

slim --help
# コマンド一覧が表示される
```
