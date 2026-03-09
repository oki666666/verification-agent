# Harness Engineering Best Practices 2026 — 実行ログ

## 実行した検証

### 1. agentsgen のインストール

**コマンド:**
```bash
sudo apt install -y python3.12-venv
pip install pipx
python3 -m pipx install git+https://github.com/markoblogo/AGENTS.md_generator.git
export PATH="$PATH:/home/ubuntu/.local/bin"
```

**出力:**
```
installed package agentsgen 0.1.0, installed using Python 3.12.3
These apps are now globally available
  - agents
  - agentsgen
```

**結果:** ✅ 成功

---

### 2. バージョン確認

**コマンド:**
```bash
agentsgen --version
```

**出力:**
```
0.1.0
```

**結果:** ✅ 成功

---

### 3. スタック自動検出 (detect)

**コマンド (対象: /workspace):**
```bash
agentsgen detect
```

**出力:**
```
primary_stack: static
commands: (none)
evidence:
```

**観察:** このリポジトリは「static」スタックとして認識される（package.json なし、requirements.txt なし）。

---

### 4. 設定チェック (check)

**コマンド (対象: /workspace):**
```bash
agentsgen check
```

**出力:**
```
- Missing .agentsgen.json. Run: agentsgen init
```

**結果:** `.agentsgen.json` がないため設定未完了。

---

### 5. テスト用ディレクトリで init を実行

**コマンド (対象: /tmp/agentsgen-test):**
```bash
mkdir /tmp/agentsgen-test && cd /tmp/agentsgen-test
agentsgen init . --defaults --autodetect
```

**出力:**
```
┏━━━━━━━━━┳━━━━━━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━━━┓
┃ Action  ┃ Path               ┃ Message        ┃
┡━━━━━━━━━╇━━━━━━━━━━━━━━━━━━━━╇━━━━━━━━━━━━━━━━┩
│ created │ AGENTS.md          │ created        │
│ created │ RUNBOOK.md         │ created        │
│ updated │ prompt/execspec.md │ prompt written │
└─────────┴────────────────────┴────────────────┘
```

**生成されたファイル:**
- `AGENTS.md` (237 行) — セクション構造、ガードレール、ワークフロー、スタイルガイドを含む
- `RUNBOOK.md` (22 行) — クイックスタート・コマンド・トラブルシューティングのテンプレート
- `.agentsgen.json` — 設定ファイル（マーカー設定、スタック情報）
- `prompt/execspec.md` — AI 向けプロンプトテンプレート

**結果:** ✅ 成功

---

### 6. update のドライラン

**コマンド:**
```bash
agentsgen update --dry-run
```

**出力:**
```
┏━━━━━━━━━┳━━━━━━━━━━━━┳━━━━━━━━━━━━┓
┃ Action  ┃ Path       ┃ Message    ┃
┡━━━━━━━━━╇━━━━━━━━━━━━╇━━━━━━━━━━━━┩
│ skipped │ AGENTS.md  │ no changes │
│ skipped │ RUNBOOK.md │ no changes │
└─────────┴────────────┴────────────┘
```

**結果:** ✅ マーカーベースの安全な更新が機能している

---

## 注目した観察点

### 記事の推奨 vs. agentsgen の現実

| 指標 | 記事の推奨 | agentsgen の生成結果 |
|------|-----------|---------------------|
| AGENTS.md の行数 | 20〜30 行 | **237 行** |
| 内容の密度 | 非自明な内容のみ | 包括的テンプレート（汎用的な内容も含む） |

**解釈:** agentsgen は「包括的テンプレートを生成し、チームがカスタマイズして削除する」アプローチ。記事の推奨（20-30行）はカスタマイズ後の目標値。矛盾ではなく補完関係。

### 現在の /workspace/AGENTS.md

- 現在 **156 行**
- 記事の推奨（20-30行）より大幅に長い
- ただし、このリポジトリの AGENTS.md は Verification Agent のパイプライン全体を記述しているため、性質が異なる
