# Harness Engineering Best Practices 2026 検証レポート — 2026-03-09

## 結論

⚠️ **条件付き採用**

---

## 何ができるか

「ハーネスエンジニアリング」は AI エージェントを安定稼働させるためのインフラ設計手法で、
AGENTS.md の書き方・維持方法、エージェントが人間に確認を求めないための設計パターンをまとめた記事。
関連ツール `agentsgen` は AGENTS.md と RUNBOOK.md を安全に自動生成・更新する CLI ツール。

---

## 動作確認結果

**一部成功**

| 項目 | 結果 |
|------|------|
| agentsgen インストール | ✅ 成功 (v0.1.0) |
| `agentsgen detect` (スタック検出) | ✅ 成功（static スタック認識） |
| `agentsgen init` (AGENTS.md 生成) | ✅ 成功（237行のテンプレート生成） |
| `agentsgen update --dry-run` | ✅ 成功（マーカー安全更新を確認） |
| 記事の推奨手法を即座に適用 | ⚠️ 要判断（既存 AGENTS.md との整合性） |

---

## 採用する場合のセットアップ

### agentsgen のインストール

```bash
sudo apt install -y python3.12-venv
pip install pipx
python3 -m pipx install git+https://github.com/markoblogo/AGENTS.md_generator.git
echo 'export PATH="$PATH:/home/ubuntu/.local/bin"' >> ~/.bashrc
source ~/.bashrc
```

### 既存リポジトリへの適用（安全に試す場合）

```bash
# バックアップを取ってから初期化
git commit -am "backup: before agentsgen init"
agentsgen init . --defaults --autodetect
git diff  # 差分を確認
```

### 記事の推奨事項を手動で適用する場合

AGENTS.md を見直すチェックリスト:
- [ ] 20〜30 行を目標に削減
- [ ] コードスタイルルールを削除（linter に委ねる）
- [ ] ディレクトリ構造の説明を削除（変わりやすいため）
- [ ] 汎用的なプログラミングアドバイスを削除
- [ ] プロジェクト固有の非自明な情報だけを残す

---

## 懸念点

1. **agentsgen の生成物が記事の推奨と矛盾**: 記事は「20〜30 行」を推奨しているが、agentsgen は 237 行のテンプレートを生成する。カスタマイズ後の目標値として理解すれば矛盾ではないが、使い始めの混乱点になりうる。

2. **agentsgen のスター数が 2**: コミュニティ検証が少ない。本番リポジトリへの適用は慎重に。

3. **このリポジトリへの agentsgen 適用は非推奨**: `/workspace/AGENTS.md` は Verification Agent のパイプライン全体を定義しており、agentsgen の「汎用テンプレート」とは性質が異なる。上書きすると動作が壊れる。

4. **記事の方法論（ハーネス設計）は有用**: エージェントが人間に確認を求めないための設計パターン（Chrome MCP での自己検証など）は参考になる。

---

## 参照

- 元記事: https://nyosegawa.github.io/posts/harness-engineering-best-practices-2026/
- agents-md-generator 記事: https://nyosegawa.github.io/posts/agents-md-generator/
- agentsgen GitHub: https://github.com/markoblogo/AGENTS.md_generator
- LangChain ハーネス事例: https://blog.langchain.com/improving-deep-agents-with-harness-engineering/
- Slack スレッド: https://times-oki (ts: 1773063181.874399)
