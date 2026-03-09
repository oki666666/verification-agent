# Colors & Fonts MCP 検証レポート — 2026-03-09

## 結論

✅ **採用**

## 何ができるか

`@colorsandfonts/mcp` は、AI アシスタント（Claude、Cursor など）がカラーパレットを生成・変換・アクセシビリティ検証し、Figma トークン・Tailwind・CSS Variables など多様な形式でエクスポートできる MCP サーバー。  
API キー不要・完全ローカル動作で、yuki930 が指摘した「AI 生成コンテンツで色・フォントがばらつく問題」に対し、**デザイントークンレベルで一貫性を担保**するアプローチを実現する。

## 動作確認結果

**成功** — 全 7 テスト通過

| テスト | 結果 |
|--------|------|
| npm install（118 packages） | ✅ |
| npm audit | ✅ 脆弱性ゼロ |
| MCP サーバー起動 | ✅ stdio 正常 |
| tools/list（6ツール確認） | ✅ |
| generate_palette（5色パレット生成） | ✅ |
| export_palette（Figma トークン形式） | ✅ |
| check_contrast（WCAG 2.1 + APCA） | ✅ |

## 採用する場合のセットアップ

```json
// .cursor/mcp.json に追記
{
  "mcpServers": {
    "colorsandfonts": {
      "command": "npx",
      "args": ["-y", "@colorsandfonts/mcp"]
    }
  }
}
```

追加後に Cursor を再起動すると、以下のツールが使用可能になる:
- `generate_palette` — ブランドカラーから5色パレット生成
- `generate_monochromatic` — 11シェードのカラースケール
- `export_palette` — Figma/Tailwind/CSS Variables 等でエクスポート
- `check_contrast` — アクセシビリティチェック（WCAG 2.1 / APCA）
- `parse_color` — Hex/RGB/HSL/OKLCH 相互変換

## 懸念点

- 個人開発者によるメンテナンス（Michael Andreuzza）のため、長期サポートは未確定
- MCP パッケージとして公開から約3週間と比較的新しい
- フォント管理機能は名称に含まれるが MCP ツールとしては提供されていない（カラーのみ）
- `generate_random_palette` の引数スキーマが空（いつでも使えるが、オプション指定不可）

## 参照

- GitHub: https://github.com/michael-andreuzza/colorsandfonts.com/tree/main/packages/mcp
- ドキュメント: https://www.colorsandfonts.com/mcp/
- npm: https://www.npmjs.com/package/@colorsandfonts/mcp
- Slack スレッド: https://times-oki.slack.com/archives/C07SWPXBL7L/p1773033352753689
- 参照ツイート: https://x.com/yuki930/status/2030804065475858558?s=20
