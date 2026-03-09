# Harness Engineering Best Practices 2026 — リサーチ

## 概要

**記事 URL**: https://nyosegawa.github.io/posts/harness-engineering-best-practices-2026/
**著者**: 逆瀬川 (nyosegawa)
**種別**: ブログ記事（方法論 + 関連ツール紹介）

---

## 何についての記事か（1〜3文）

「ハーネスエンジニアリング」とは、AI エージェントを取り巻くインフラ・仕組みを設計する技術分野。
モデル自体の性能ではなく、エージェントを正しく動かすための「ハーネス（制御系）」の設計が 2026 年の競争優位になるという主張。
具体的には `AGENTS.md` の書き方・管理方法、エージェントが人間に確認を求めないための設計が中心テーマ。

---

## 主な内容・ユースケース

### AGENTS.md のベストプラクティス
- **20〜30行以内** に収める（LLM が確実に従えるのは 150〜200 命令、システムプロンプトが大半を消費するため）
- 指示が増えるほど全体の遵守率が均等に下がる（Instruction Degradation）
- **書くべき内容**: プロジェクト固有の判断基準、非自明なビルド/テストコマンド、ドメイン固有用語
- **書いてはいけない内容**: コードスタイルルール（linter に委ねる）、頻繁に変わるディレクトリ構造、汎用的なプログラミングアドバイス
- **生きたドキュメント**として扱う → エージェントがコードから推測できるようになったら削除

### エージェントが人間のボトルネックにならないための設計
- エージェントが確認を求める前にスキルをロードする（「ユーザーへの質問前に実行」などのトリガー設計）
- git push、デプロイ、ファイル削除、Slack 送信、アーキテクチャ判断をエージェントが自律的に行えるよう設計
- Chrome MCP を使って UI のスクリーンショット・コンソールログを自分で確認 → 人間の目視確認なしに自己検証

### 関連ツール: agents-md-generator
- nyosegawa 作の AGENTS.md 自動生成・維持ツール
- 参照: https://nyosegawa.github.io/posts/agents-md-generator/
- 設計原則:
  1. `## Core Principles` セクション（明示的なフォーマット）
  2. 埋めて削除するプレースホルダーセクション
  3. 「ファイルを簡潔に保て」というメンテナンスノート

### 関連ツール: markoblogo/AGENTS.md_generator (agentsgen)
- CLI ツール。マーカーベースのパッチで AGENTS.md と RUNBOOK.md を安全に生成
- エージェントが宣言されていない部分を書き換えられないよう設計
- GitHub: https://github.com/markoblogo/AGENTS.md_generator

---

## 技術スタック

| 要素 | 詳細 |
|------|------|
| 対象環境 | Cursor、Claude Code、GitHub Copilot、その他 Coding Agent |
| 関連ファイル | `AGENTS.md`、`.cursor/rules/`、`RUNBOOK.md` |
| 関連ツール | agents-md-generator、agentsgen CLI、Chrome MCP |
| 言語依存 | なし（方法論・設定ファイルの話） |

---

## 類似コンセプトとの比較

| コンセプト | 違い |
|-----------|------|
| Cursor Rules (`.mdc`) | Cursor 固有。AGENTS.md は複数エージェント共通規格 |
| CLAUDE.md | Anthropic が推奨する Claude Code 向け。AGENTS.md は多エージェント対応 |
| `.cursorrules` | レガシー形式。`.cursor/rules/` へ移行推奨 |

---

## 参照リンク

- 記事: https://nyosegawa.github.io/posts/harness-engineering-best-practices-2026/
- agents-md-generator の記事: https://nyosegawa.github.io/posts/agents-md-generator/
- markoblogo/AGENTS.md_generator: https://github.com/markoblogo/AGENTS.md_generator
- LangChain ハーネスの事例: https://blog.langchain.com/improving-deep-agents-with-harness-engineering/
