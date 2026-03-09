# Colors & Fonts MCP — 環境構築

## 前提条件

- Node.js v18 以上（確認: `node --version`）
- npm または npx

## インストール方法

### 方法 1: npx（推奨・インストール不要）

```bash
# インストール不要でそのまま実行可能
npx @colorsandfonts/mcp
```

### 方法 2: グローバルインストール

```bash
npm install -g @colorsandfonts/mcp
```

### インストール結果

```
added 118 packages in 2s
34 packages are looking for funding

# セキュリティチェック
npm audit → found 0 vulnerabilities ✅
```

## Cursor への設定

`.cursor/mcp.json` に以下を追記する:

```json
{
  "mcpServers": {
    "colorsandfonts": {
      "command": "npx",
      "args": ["-y", "@colorsandfonts/mcp"]
    }
  }
}
```

## VS Code への設定

`.vscode/mcp.json`:

```json
{
  "mcpServers": {
    "colorsandfonts": {
      "command": "npx",
      "args": ["-y", "@colorsandfonts/mcp"]
    }
  }
}
```

## Claude Desktop への設定

`claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "colorsandfonts": {
      "command": "npx",
      "args": ["-y", "@colorsandfonts/mcp"]
    }
  }
}
```

## 必要な環境変数・APIキー

**なし** — API キー・認証情報は一切不要

## 設定完了後

- Cursor/VS Code を再起動
- MCP サーバーが自動起動し、AI アシスタントが以下のツールを使用可能になる:
  - `generate_palette`
  - `generate_monochromatic`
  - `generate_random_palette`
  - `export_palette`
