# oki666666 — Verification Agent

Slack に「試す → [URL]」と投稿するだけで、AIが自動的に検証して結果を報告するリポジトリ。

## 使い方

`#times-oki` に投稿するだけ:

```
試す → https://github.com/xxx/some-mcp-server
これ試して https://www.npmjs.com/package/xxx
try → https://zenn.dev/xxx/articles/xxx
```

→ Cursor Automation が自動で以下を実行:

```
Research（何か調べる）
    ↓
Security Check（安全か確認）
    ↓
Setup（環境構築）
    ↓
Execute（実際に動かす）
    ↓
Report（結果をまとめる）
    ↓
Slack に通知 + PR 作成
```

## 結果が良ければ

スレッドに「使う」と返信 → Applied Bot が `.cursor/` への適用 PR を作成。

## ディレクトリ

| パス | 内容 |
|------|------|
| `Flow/YYYY-MM-DD/[ツール名]/` | 各検証の結果ファイル |
| `applied/mcp.json` | 採用済み MCP サーバー設定 |
| `applied/rules/` | 採用済み Cursor ルール |
| `applied/scripts/` | 採用済みスクリプト |
| `applied/prompts/` | 採用済みプロンプトテンプレート |
| `AGENTS.md` | エージェントの行動指針（パイプライン定義）|
