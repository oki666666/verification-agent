# impeccable リサーチ — 2026-03-08

## 概要

**impeccable** は、Anthropic の `frontend-design` スキルをベースにした、AIコーディングアシスタント向けのデザインスキルパッケージ。フロントエンドデザインの品質を高める語彙・コマンド・ガイドラインを AI に提供する。

## 何をするツール・サービスか

- AI コーディングツール（Cursor, Claude Code, Gemini CLI 等）に「デザインの目」を持たせるプロンプトスキルセット
- タイポグラフィ、カラー、レイアウト、モーションのパターン・アンチパターンをまとめた設計語彙を提供
- `/polish`, `/audit`, `/distill` など 18 種類のデザインコマンドを追加する

## 主な機能・ユースケース

### コマンド一覧 (18スキル)

| コマンド | 説明 |
|---------|------|
| `/polish` | リリース前の最終品質チェック。アライメント・スペーシング・一貫性の修正 |
| `/audit` | アクセシビリティ・パフォーマンス・テーマ・レスポンシブのポイント総合監査 |
| `/distill` | デザインをシンプルかつ本質的に絞り込む |
| `/bolder` | ビジュアルコントラスト・インパクトを強化する |
| `/animate` | アニメーション・トランジションを追加・改善する |
| `/clarify` | UXライティングと情報設計の改善 |
| `/colorize` | カラーパレットとテーマの一貫性を向上 |
| `/critique` | デザイン判断を批評的に評価する |
| `/delight` | マイクロインタラクション・ディライトの追加 |
| `/extract` | コンポーネントやパターンの切り出し |
| `/frontend-design` | 本体スキル。フロントエンドデザインの包括的ガイドライン |
| `/harden` | エラーステート・エッジケース強化 |
| `/normalize` | デザインシステム・一貫性の統一 |
| `/onboard` | オンボーディング体験の設計 |
| `/optimize` | パフォーマンス最適化 |
| `/quieter` | ビジュアルノイズの削減 |
| `/adapt` | レスポンシブ対応・環境適応 |
| `/teach-impeccable` | スキル使い方のガイド |

### ユースケース

- AIが生成したUIが「AI感丸出し」になってしまう問題を解決
- フロントエンド開発時に品質を高めるレビュープロセスを自動化
- プロジェクト横断でデザイン基準を統一する

## 技術スタック

- **言語**: Markdown（スキルファイル）/ YAML frontmatter
- **配布形式**: npm経由（`npx skills add`）/ GitHub リポジトリ / ZIPダウンロード
- **依存関係**: `skills` CLI（npm）
- **インストール先**: `.agents/skills/` ディレクトリ（プロジェクトルート）

## 対応プラットフォーム

- Cursor
- Claude Code
- Gemini CLI
- Codex CLI
- VS Code Copilot
- Google Antigravity
- Kiro
- Amp, Cline（自動検出）

## 類似ツールとの比較

| ツール | 特徴 |
|--------|------|
| Anthropic frontend-design (元) | シンプルなデザインガイドライン。impeccable はこれを拡張 |
| Cursor rules (.mdc) | 汎用ルール。impeccable はデザイン特化のスキルセット |
| Design systems (Storybook等) | コンポーネント管理。impeccable はAIへの指示語彙 |

## 公式リソース

- **公式サイト**: https://impeccable.style/
- **GitHub**: https://github.com/pbakaus/impeccable
- **スキルレジストリ**: https://skills.sh/pbakaus/impeccable
- **Claude Code Marketplace**: https://claudemarketplaces.com/plugins/pbakaus-impeccable
