# Colors & Fonts MCP — セキュリティチェック

## パッケージ基本情報

| 項目 | 内容 |
|------|------|
| パッケージ名 | `@colorsandfonts/mcp` |
| バージョン | 1.1.0 (最新) |
| 公開日 | 2026年2月中旬（約3週間前） |
| ライセンス | **MIT** |
| npm バージョン数 | 5バージョン（活発に開発中） |

## メンテナー・組織

- **メンテナー**: Michael Andreuzza (`michaelandreuzzavega@gmail.com`)
- **組織**: 個人開発者
- **GitHub**: https://github.com/michael-andreuzza（277 followers）
- **プロジェクト**: Colors & Fonts（2018年3月16日ローンチ、実績ある OSS ツール）
- **サイト**: https://www.colorsandfonts.com/（Astro + Tailwind CSS で構築）

## 依存関係

```
@modelcontextprotocol/ext-apps: ^1.0.1  (公式 MCP SDK)
@modelcontextprotocol/sdk: ^1.0.0       (公式 MCP SDK)
chroma-js: ^2.4.2                        (色操作ライブラリ・定番)
color-convert: ^2.0.1                    (色変換ライブラリ・定番)
cross-env: ^10.1.0                       (環境変数ヘルパー)
vite-plugin-singlefile: ^2.3.0           (ビルドツール)
vite: ^7.3.1                             (ビルドツール)
zod: ^3.22.0                             (スキーマバリデーション)
```

- 主要依存関係はすべて広く使われている信頼性の高いパッケージ
- 公式 MCP SDK (`@modelcontextprotocol/sdk`) を使用

## 既知の脆弱性

- CVE: 検索結果で該当なし
- GitHub Issues に "security" タグ: 確認できず（個人プロジェクトのため Issue トラッカー非公開の可能性）
- npm audit: 単体パッケージのため直接監査不可（`npx` 経由での実行のため）

## 要求する権限・アクセス範囲

| アクセス | 内容 |
|---------|------|
| ネットワーク | **不要**（ローカル実行のみ） |
| ファイルシステム | 読み取り不要、出力のみ（MCP レスポンス経由） |
| 環境変数 | **不要**（API キー一切不要） |
| 外部 API | **なし**（完全ローカル動作） |

## リスク評価

- ローカル実行でネットワーク通信なし → データプライバシーリスク低
- MIT ライセンスで商用利用可
- 個人開発者だが 2018 年からの実績あるプロジェクト
- 公開 3 週間と比較的新しい MCP パッケージ → 長期サポートは未確認

## 総合判定

### ✅ 安全: 使用推奨

**理由**:
- MIT ライセンスで商用利用可
- 完全ローカル動作で外部通信なし
- API キー不要でセキュリティリスクが極めて低い
- 定番ライブラリのみを依存関係に使用
- 公式 MCP SDK 準拠
