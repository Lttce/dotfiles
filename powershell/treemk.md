# treemk

フォルダ構造を作り直すための `mkdir` コマンドを出力する。何も作成・変更しない。

## 導入

`treemk.ps1` を好きなフォルダに置く。`notepad $PROFILE` で次の行を追加し、PowerShell を開き直す。

```powershell
. "C:\tools\treemk.ps1"  # 置いた場所に合わせる
```

## 使い方

```powershell
treemk                  # mkdir の行を表示
treemk | clip           # mkdir の行をコピー
treemk -Path D:\proj    # 対象フォルダを指定
treemk -Force           # 隠しフォルダも含める
```

コピー先に `cd` して貼り付ければ、フォルダ構造だけ複製できる（パスは相対パス）。構造を見たいときは `tree` を使う。
