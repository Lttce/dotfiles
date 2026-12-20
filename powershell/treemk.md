# treemk

フォルダ構造を `tree` で表示し、同じ構造を作る `mkdir` コマンドを出力する。何も作成・変更しない。

## 導入

`$PROFILE` に追加して PowerShell を開き直す。

```powershell
. "C:\tools\treemk.ps1"
```

## 使い方

```powershell
treemk                  # tree と mkdir を表示
treemk -NoTree | clip   # mkdir の行だけコピー
treemk -Path D:\proj    # 対象フォルダを指定
treemk -Force           # 隠しフォルダも含める
```

コピー先に `cd` して貼り付ければ、フォルダ構造だけ複製できる（パスは相対パス）。
