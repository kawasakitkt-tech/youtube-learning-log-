# YouTube Learning Log

YouTube での学習内容を記録・整理するリポジトリです。

## ディレクトリ構造

```
youtube-learning-log/
├─ README.md                    # このファイル
├─ templates/
│  └─ video-note-template.md   # ビデオノートのテンプレート
├─ logs/                        # 学習ログの保存先
│  └─ YYYY/MM/YYYY-MM-DD_*.md
├─ scripts/
│  └─ new-note.ps1             # 新しいノート作成スクリプト
└─ .gitignore
```

## 使い方

### 新しいログを作成する

PowerShell スクリプトを使用して新しいノートを作成します：

```powershell
.\scripts\new-note.ps1 -Title "動画のタイトル"
```

### ノートフォーマット

`templates/video-note-template.md` に従ってノートを記述してください。

## 内容

- 視聴した動画のタイトルと URL
- 学習内容のまとめ
- 重要なポイント
- 実装したコード例
- 参考になった部分
