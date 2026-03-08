# impeccable 検証レポート — 2026-03-08

## 結論

✅ **採用**

## 何ができるか

Anthropic の `frontend-design` スキルを拡張した AIコーディングアシスタント向けデザインスキルセット。`/polish`・`/audit`・`/colorize` など 18 種類のデザインコマンドを Cursor・Claude Code・Gemini CLI 等に追加し、AI が生成するフロントエンドの「AI感丸出し」デザインを改善するための語彙とガイドラインを提供する。

## 動作確認結果

**成功**

```
✓ npx skills add pbakaus/impeccable --yes
✓ 18 スキルをインストール（約 1.5 秒）
✓ 全スキルのセキュリティスキャン: Safe / 0 alerts / Low Risk
✓ .agents/skills/ に 18 ディレクトリ + SKILL.md 計 3082 行が展開された
✓ frontend-design スキルには 7 つのリファレンスドキュメントも含まれる
```

## 採用する場合のセットアップ

```bash
# プロジェクトルートで実行（ワンコマンドで完了）
npx skills add pbakaus/impeccable --yes

# インストール確認
ls .agents/skills/
```

その後、Cursor のチャットで以下のコマンドが使用可能になる：

| コマンド | 用途 |
|---------|------|
| `/polish` | リリース前品質チェック |
| `/audit` | アクセシビリティ・パフォーマンス総合監査 |
| `/distill` | デザインをシンプルに絞り込む |
| `/bolder` | コントラスト・インパクト強化 |
| `/animate` | アニメーション改善 |
| `/colorize` | カラーパレット統一 |
| `/harden` | エラーステート強化 |
| `/normalize` | デザインシステム統一 |
| `/quieter` | ビジュアルノイズ削減 |
| `/delight` | マイクロインタラクション追加 |

## 懸念点

- **個人メンテナー**: Paul Bakaus 氏（元 Google）の個人プロジェクト。長期的なメンテナンス継続性はリスク
- **AI権限**: スキルは「フルエージェント権限で実行される」と警告あり（ただしスキルファイル自体はMarkdown）
- **API キー不要**: 完全にローカル動作のため、情報漏洩リスクなし

## 参照

- GitHub: https://github.com/pbakaus/impeccable
- 公式サイト: https://impeccable.style/
- スキルレジストリ: https://skills.sh/pbakaus/impeccable
- Slack スレッド: https://findy-us.slack.com/archives/C07SWPXBL7L/p1772976083203219
