# impeccable セットアップ — 2026-03-08

## 前提条件

- Node.js / npm（npx が使えること）
- 対応 AI ツール（Cursor, Claude Code, Gemini CLI 等）のいずれか

## インストール方法

### 方法 1: npx skills コマンド（推奨）

プロジェクトルートで実行：

```bash
# インタラクティブ選択あり
npx skills add pbakaus/impeccable

# 全スキルを一括インストール（プロンプトなし）
npx skills add pbakaus/impeccable --yes

# グローバルインストール（全プロジェクトで使用）
npx skills add pbakaus/impeccable --yes --global
```

### 方法 2: ZIP ダウンロード（手動）

1. https://impeccable.style/ から Universal ZIP をダウンロード
2. プロジェクトルートに展開
3. `.agents/skills/` ディレクトリが作成される

### 方法 3: Claude Code Marketplace

```
/plugin marketplace add pbakaus/impeccable
```
その後、Discover タブからインストール

## インストール後のファイル構造

```
プロジェクトルート/
└── .agents/
    └── skills/
        ├── adapt/
        │   └── SKILL.md
        ├── animate/
        │   └── SKILL.md
        ├── audit/
        │   └── SKILL.md
        ├── bolder/
        │   └── SKILL.md
        ├── clarify/
        │   └── SKILL.md
        ├── colorize/
        │   └── SKILL.md
        ├── critique/
        │   └── SKILL.md
        ├── delight/
        │   └── SKILL.md
        ├── distill/
        │   └── SKILL.md
        ├── extract/
        │   └── SKILL.md
        ├── frontend-design/
        │   ├── SKILL.md
        │   └── reference/
        │       ├── color-and-contrast.md
        │       ├── interaction-design.md
        │       ├── motion-design.md
        │       ├── responsive-design.md
        │       ├── spatial-design.md
        │       ├── typography.md
        │       └── ux-writing.md
        ├── harden/
        │   └── SKILL.md
        ├── normalize/
        │   └── SKILL.md
        ├── onboard/
        │   └── SKILL.md
        ├── optimize/
        │   └── SKILL.md
        ├── polish/
        │   └── SKILL.md
        ├── quieter/
        │   └── SKILL.md
        └── teach-impeccable/
            └── SKILL.md
```

## 必要な環境変数・APIキー

**不要** — 設定なしで使用可能。

## 実行環境での動作確認

```bash
# インストール確認
ls .agents/skills/

# バージョン確認
npx skills --version
```

## セットアップ結果（2026-03-08 実行）

```
$ npx skills add pbakaus/impeccable --yes

✓ Repository cloned
✓ Found 18 skills
✓ Installing all 18 skills
✓ 41 agents
✓ Installing to: Cursor
✓ Installed 18 skills
```

インストール先: `.agents/skills/` (プロジェクトルート)

## Cursor での使い方

1. プロジェクトルートに `.agents/skills/` をインストール済みであること
2. Cursor のチャットで `/polish` などのコマンドを使用
3. または `@` でスキルを参照

## 注意事項

- スキルファイルは `.agents/skills/` に配置するため、**git への追加を推奨**（チームで共有できる）
- `.gitignore` に `.agents/` が含まれている場合は除外設定を確認
