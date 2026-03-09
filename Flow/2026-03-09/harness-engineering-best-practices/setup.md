# Harness Engineering Best Practices 2026 — セットアップ

## セットアップの方向性

この記事は**方法論 + ツール紹介**の記事。以下の 2 軸でセットアップを記録する。

1. **記事の推奨事項を実践する** → AGENTS.md のレビューと改善
2. **agentsgen CLI ツールを試す** → 実際にインストール・実行

---

## agentsgen のインストール

### 前提条件

- Python 3.12+
- `python3.12-venv` パッケージ（Ubuntu/Debian の場合）
- インターネット接続（GitHub からクローン）

### インストール手順

```bash
# Ubuntu/Debian の場合、まず venv パッケージをインストール
sudo apt install -y python3.12-venv

# pipx でインストール（推奨）
pip install pipx
python3 -m pipx install git+https://github.com/markoblogo/AGENTS.md_generator.git

# PATH に追加
export PATH="$PATH:/home/ubuntu/.local/bin"
# 永続化する場合は ~/.bashrc or ~/.zshrc に追加
echo 'export PATH="$PATH:/home/ubuntu/.local/bin"' >> ~/.bashrc
```

### インストール確認

```bash
agentsgen --version
# → 0.1.0
```

### インストール結果

✅ インストール成功（バージョン 0.1.0）

```
installed package agentsgen 0.1.0, installed using Python 3.12.3
These apps are now globally available
  - agents
  - agentsgen
```

---

## 利用可能なコマンド一覧

| コマンド | 用途 |
|---------|------|
| `agentsgen init . --defaults --autodetect` | リポジトリの初期化（AGENTS.md + RUNBOOK.md 生成） |
| `agentsgen update --dry-run --print-diff` | ドライラン（変更内容のプレビュー） |
| `agentsgen update` | マーカーセクションを更新 |
| `agentsgen detect` | スタック・ツール・コマンドを自動検出 |
| `agentsgen check` | 設定の検証 |
| `agentsgen pack . --autodetect` | LLMO Pack（AI 可読ドキュメント）の生成 |

---

## 必要な環境変数・APIキー

なし（ローカル CLI、ネットワーク不要）

---

## 設定ファイル

- `.agentsgen.json` — agentsgen の設定ファイル（`agentsgen init` で自動生成）
- `AGENTS.md` — 生成・更新対象
- `RUNBOOK.md` — 生成・更新対象
