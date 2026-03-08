# slim.sh リサーチ — 2026-03-08

## 何をするツールか

`slim`（slim.sh）は、ローカル開発サーバーに **HTTPS 付きの `.test` ドメイン**を割り当て、さらに **公開 URL トンネル**（slim.show）を提供する CLI ツール。ngrok の代替として機能しつつ、ローカル開発体験に特化している。

例: `localhost:3000` → `https://myapp.test`（ローカル） または `https://demo.slim.show`（インターネット公開）

## 主な機能・ユースケース

- **ローカル HTTPS ドメイン**: `.test` ドメインを localhost ポートにマッピング。CA 証明書を自動生成し、ブラウザ警告なし
- **パスルーティング**: 1つのドメインで `/api` → ポート 8080、その他 → ポート 3000 のような分岐
- **インターネット共有（トンネル）**: `slim share` で公開 URL を発行（カスタムサブドメイン・パスワード保護・TTL 設定可）
- **WebSocket / HMR サポート**: Next.js、Vite 等がそのまま動作
- **プロジェクト設定**: `.slim.yaml` でチームと dev 環境を共有
- **ヘルスモニタリング**: `slim list` でドメインと上流サーバーの状態を確認
- **アクセスログ**: full / minimal / off の 3 段階

## 技術スタック

- 言語: Go（シングルバイナリ）
- 動作環境: macOS / Linux
- ライセンス: MIT（GitHub より確認）
- バージョン: v0.7.4（2026-03-08 時点）
- Go 1.25 以上でビルド可能

## 類似ツールとの比較

| ツール | ローカル HTTPS | トンネル | 無料 | 設定不要 |
|--------|:--------------:|:-------:|:----:|:--------:|
| slim.sh | ✅ `.test` ドメイン | ✅ slim.show | ✅ | ✅ |
| ngrok | ❌（有料プランのみ） | ✅ | 一部 | ✅ |
| localhost.run | ❌ | ✅ | ✅ | ✅ |
| mkcert + caddy | ✅ | ❌ | ✅ | ❌ 要設定 |

## 公式ドキュメント / リンク

- 公式サイト: https://slim.sh/
- GitHub: https://github.com/kamranahmedse/slim
- 作者: Kamran Ahmed（[@kamrify](https://x.com/kamrify)）
- インストール: `curl -sL https://slim.sh/install.sh | sh`
