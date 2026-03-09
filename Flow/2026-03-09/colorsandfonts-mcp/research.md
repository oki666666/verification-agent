# Colors & Fonts MCP — リサーチ

## 何をするツール/サービスか

`@colorsandfonts/mcp` は、AIエージェント（Claude、Cursor など）がカラーパレットを生成・変換・エクスポートできる MCP（Model Context Protocol）サーバー。  
IDE 上でナチュラルランゲージからプロフェッショナルなカラーパレットを作成でき、Figma トークン・Tailwind・CSS Variables など多様な形式で出力できる。

## なぜこのツールを試すか

yuki930（SmartBank）のツイートでシェアされた問題意識:
> 「AIでスライドを生成したら、色もフォントも全部違って困った——ので仕組みから考えてみた話」

AI 生成コンテンツで色・フォントがばらつく根本原因はデザイントークンの不在。  
このツールはその問題を MCP レベルで解決する — AI が一貫したカラーパレットを生成・適用できるようになる。

## 主な機能・ユースケース

| 機能 | 説明 |
|------|------|
| `generate_palette` | ベースカラーから5色のハーモニアスパレット生成 |
| `generate_monochromatic` | ベースカラーから11シェードのモノクロスケール生成 |
| `generate_random_palette` | インスピレーション用ランダムパレット生成 |
| `export_palette` | 各種形式でエクスポート |
| カラー変換 | Hex ↔ RGB ↔ HSL ↔ OKLCH ↔ Display P3 ↔ HSV ↔ CMYK |
| アクセシビリティ | WCAG 2.1 および APCA コントラスト比チェック |

### エクスポート対応形式
- Tailwind CSS v4
- SCSS / CSS Variables
- Figma Tokens (JSON)
- iOS Swift
- Android XML
- SVG

### パレットスタイル
`corporate` / `vibrant` / `muted` / `dark` / `earthy` / `pastel` / `mono` / `high-contrast`

## 技術スタック

- **言語**: TypeScript / JavaScript (Node.js)
- **プロトコル**: Model Context Protocol (MCP)
- **実行方式**: `npx` でローカル実行（サーバー不要）
- **依存関係**: npm パッケージ `@colorsandfonts/mcp` (v1.1.0)
- **対応 IDE**: Cursor / VS Code / Claude Desktop / Codex / OpenCode

## 類似ツールとの比較

| ツール | 特徴 | 差異 |
|--------|------|------|
| Color Converter MCP | 単純な色変換のみ | 機能が限定的 |
| colors-mcp (VS Marketplace) | VS Code 拡張 | MCP 非対応 |
| **Colors & Fonts MCP** | パレット生成 + 変換 + エクスポート + アクセシビリティ | 最も機能豊富 |

## 公式ドキュメント

- 公式サイト: https://www.colorsandfonts.com/mcp/
- npm: https://www.npmjs.com/package/@colorsandfonts/mcp
- GitHub: https://github.com/michael-andreuzza/colorsandfonts.com/tree/main/packages/mcp
