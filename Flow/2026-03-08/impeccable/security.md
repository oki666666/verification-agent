# impeccable セキュリティチェック — 2026-03-08

## リポジトリ情報

| 項目 | 内容 |
|------|------|
| GitHub | https://github.com/pbakaus/impeccable |
| スター数 | 481 |
| フォーク数 | 30 |
| 最終更新 | 2026-03-05 (v1.2.0 リリース) |
| メンテナー | Paul Bakaus（個人）- Google の元エンジニア/デベロッパーアドボケイト |
| ライセンス | Apache 2.0（frontend-design スキルは Anthropic の Apache 2.0 ベース） |

## セキュリティリスク評価

`npx skills add pbakaus/impeccable --yes` 実行時に **スキル CLI が自動スキャン** を実施：

| スキル | Gen スコア | Socket アラート | Snyk リスク |
|--------|-----------|----------------|------------|
| adapt | Safe | 0 alerts | Low Risk |
| animate | Safe | 0 alerts | Low Risk |
| audit | Safe | 0 alerts | Low Risk |
| bolder | Safe | 0 alerts | Low Risk |
| clarify | Safe | 0 alerts | Low Risk |
| colorize | Safe | 0 alerts | Low Risk |
| critique | Safe | 0 alerts | Low Risk |
| delight | Safe | 0 alerts | Low Risk |
| distill | Safe | 0 alerts | Low Risk |
| extract | Safe | 0 alerts | Low Risk |
| frontend-design | Safe | 0 alerts | Low Risk |
| harden | Safe | 0 alerts | Low Risk |
| normalize | Safe | 0 alerts | Low Risk |
| onboard | Safe | 0 alerts | Low Risk |
| optimize | Safe | 0 alerts | Low Risk |
| polish | Safe | 0 alerts | Low Risk |
| quieter | Safe | 0 alerts | Low Risk |
| teach-impeccable | Safe | 0 alerts | Low Risk |

詳細: https://skills.sh/pbakaus/impeccable

## 要求する権限・アクセス範囲

- **ファイルシステム**: `.agents/skills/` ディレクトリへの書き込み（ローカルのみ）
- **ネットワーク**: GitHub からのリポジトリクローン
- **環境変数**: 不要
- **APIキー**: 不要
- **実行時権限**: なし（スキルファイルはMarkdownのみ。コードは実行されない）

## 懸念点

- **個人メンテナー**: 企業ではなく個人が管理。継続性に依存するリスクあり
- **AI エージェント権限**: スキルのインストール時に `Review skills before use; they run with full agent permissions.` という警告が表示される → スキル自体はMarkdownだが、AIエージェントがそれを実行する際は通常の権限で動作
- **known CVE**: 特になし

## 総合判定

**✅ 安全: 使用推奨**

- スキルファイルは純粋な Markdown テキストで実行コードを含まない
- 全18スキルが Gen/Socket/Snyk で「Safe / 0 alerts / Low Risk」評価
- ライセンスは Apache 2.0（商用利用可）
- API キーや機密情報へのアクセスが不要
