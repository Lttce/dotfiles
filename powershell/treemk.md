# treemk

フォルダ構造を作り直すための `mkdir` コマンドを出力する。何も作成・変更しない。

## 導入

1. `treemk.ps1` の中身をコピーし、好きなフォルダに `treemk.ps1` として保存する。
2. プロファイルを開く（なければ作る）。

   ```powershell
   if (!(Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force }
   notepad $PROFILE
   ```

3. 次の行を追加して保存し、PowerShell を開き直す。パスは保存先に合わせる。先頭の `.` とスペースも必要。

   ```powershell
   . "C:\tools\treemk.ps1"
   ```

「スクリプトの実行が無効」と出る場合は、次を実行して開き直す（会社のポリシーで固定されていると変更できない）。

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## 使い方

```powershell
treemk                  # mkdir の行を表示
treemk | clip           # mkdir の行をコピー
treemk -Path D:\proj    # 対象フォルダを指定
treemk -Force           # 隠しフォルダも含める
```

コピー先に `cd` して貼り付ければ、フォルダ構造だけ複製できる（パスは相対パス）。構造を見たいときは `tree` を使う。
