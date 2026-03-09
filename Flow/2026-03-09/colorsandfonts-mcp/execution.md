# Colors & Fonts MCP — 実行・検証

## 実行環境

- Node.js: v22.21.1
- npm: 10.9.4
- OS: Ubuntu (Linux)

## 1. インストール

```bash
cd /tmp && npm install @colorsandfonts/mcp
# → added 118 packages in 2s ✅
npm audit
# → found 0 vulnerabilities ✅
```

## 2. MCP サーバー起動確認

```bash
# 初期化メッセージ送信
echo '{"jsonrpc":"2.0","method":"initialize","id":1,...}' | node dist/index.js
```

**出力:**
```
Colorsandfonts MCP server running on stdio
{"result":{"protocolVersion":"2024-11-05","capabilities":{"resources":{"listChanged":true},"tools":{"listChanged":true}},"serverInfo":{"name":"colorsandfonts","version":"1.1.0"}},"jsonrpc":"2.0","id":1}
```
**結果: ✅ 正常起動**

## 3. tools/list — ツール一覧確認

取得できたツール（6個）:

| ツール名 | 説明 |
|---------|------|
| `generate_monochromatic` | ベースカラーから11シェードのモノクロパレット生成（50〜950） |
| `generate_random_palette` | ランダムなハーモニアスパレット生成 |
| `generate_palette` | 5色パレット生成（Primary/Secondary/Accent/Neutral/Background） |
| `export_palette` | 各種形式でエクスポート（Tailwind/SCSS/CSS/Figma/JSON/Android/iOS/SVG） |
| `check_contrast` | WCAG 2.1 + APCA コントラスト比チェック |
| `parse_color` | 任意の色フォーマットを全形式に変換 |

**結果: ✅ 6ツール全て確認**

## 4. generate_palette ツール実行

**コマンド:**
```json
{
  "name": "generate_palette",
  "arguments": { "style": "corporate", "baseColor": "#0066CC" }
}
```

**出力:**
```markdown
# 5-Color Palette
Style: corporate / Base Color: #0066CC

| Role       | Hex     | RGB                | HSL              |
|------------|---------|--------------------|------------------|
| Primary    | #386f9f | rgb(56, 111, 159)  | hsl(208, 48%, 42%) |
| Secondary  | #5285b2 | rgb(82, 133, 178)  | hsl(208, 38%, 51%) |
| Accent     | #b27036 | rgb(178, 112, 54)  | hsl(28, 53%, 46%) |
| Neutral    | #627382 | rgb(98, 115, 130)  | hsl(208, 14%, 45%) |
| Background | #f2f3f4 | rgb(242, 243, 244) | hsl(208, 7%, 95%) |
```

**結果: ✅ 5色のコーポレートパレットを正常生成**

## 5. export_palette (Figma Tokens) ツール実行

**コマンド:**
```json
{
  "name": "export_palette",
  "arguments": { "color": "#0066CC", "name": "brand", "format": "figma" }
}
```

**出力（一部）:**
```json
{
  "color": {
    "brand": {
      "50": { "value": "#f5f6ff", "type": "color" },
      "600": { "value": "#0066cc", "type": "color" },
      "950": { "value": "#021b3d", "type": "color" }
    }
  }
}
```

**結果: ✅ Figma デザイントークン形式で正常エクスポート（11シェード）**

## 6. check_contrast ツール実行

**コマンド:**
```json
{
  "name": "check_contrast",
  "arguments": { "foreground": "#0066CC", "background": "#FFFFFF" }
}
```

**出力:**
```
WCAG 2.1 コントラスト比: 5.57:1
- AA (Large Text): Pass ✅
- AA (Normal Text): Pass ✅
- AAA (Large Text): Pass ✅
- AAA (Normal Text): Fail ❌ (7:1 必要)

APCA: Lc 77
- Body Text: Pass ✅
- Large/Bold Text: Pass ✅
- UI Components: Pass ✅
```

**結果: ✅ アクセシビリティチェック正常動作**

## 総合結果

| テスト | 結果 |
|--------|------|
| インストール | ✅ 成功 |
| セキュリティ audit | ✅ 脆弱性なし |
| MCP サーバー起動 | ✅ 正常 |
| tools/list | ✅ 6ツール確認 |
| generate_palette | ✅ 正常動作 |
| export_palette (Figma) | ✅ 正常動作 |
| check_contrast | ✅ 正常動作 |

**全テスト通過 ✅**
