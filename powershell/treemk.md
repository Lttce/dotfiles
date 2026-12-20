# treemk

フォルダ構造を `tree` で表示し、同じ構造を別の場所に作るための `mkdir` コマンドを標準出力に出す PowerShell 関数です。ファイルは扱わないので、フォルダの骨組みだけを複製できます。`treemk` 自体は何も作成・変更しません。

## 導入

1. `treemk.ps1` を好きな場所に置く（例: `C:\tools\treemk.ps1`）。
2. `$PROFILE` に次の 1 行を追加する。

   ```powershell
   . "C:\tools\treemk.ps1"
   ```

   `$PROFILE` がまだない場合は、先に作成する。

   ```powershell
   New-Item -ItemType File -Path $PROFILE -Force
   notepad $PROFILE
   ```

3. PowerShell を開き直す。

スクリプトの実行が禁止されている場合は、一度だけ次を実行する。

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

## 使い方

```
treemk [[-Path] <コピー元>] [-NoTree] [-Force]
```

| 引数 | 内容 | 省略時 |
|---|---|---|
| `-Path` | 対象にするフォルダ | カレントフォルダ |
| `-NoTree` | tree 表示を省き、mkdir の行だけ出す | tree 表示あり |
| `-Force` | 隠しフォルダ・システムフォルダも mkdir の行に含める | 含めない |

### 例

```powershell
PS D:\proj> treemk
フォルダー パスの一覧
D:\PROJ\
+---docs
\---src
    +---app
    \---lib
mkdir "docs"
mkdir "src"
mkdir "src\app"
mkdir "src\lib"
```

（tree 部分の表示は Windows の言語やバージョンで多少変わる。）

```powershell
treemk -Path D:\proj          # 移動せずに指定フォルダを対象にする
treemk -NoTree                # mkdir の行だけ出す
treemk -NoTree | clip         # mkdir の行をクリップボードへ
treemk -NoTree > mkdirs.txt   # ファイルに保存する
```

### よく使う流れ

```powershell
PS D:\proj> treemk                  # 構造を確認
PS D:\proj> treemk -NoTree | clip   # mkdir の行をコピー
PS D:\proj> cd E:\new
PS E:\new>  # Ctrl+V で貼り付けて Enter
```

## 仕様メモ

- 実行した場所（または `-Path`）より下のサブフォルダを、すべての階層について出す。実行した場所そのものは出さない。
- mkdir のパスはコピー元からの相対パス。作成先に `cd` してから貼り付ける。
- 出力された `mkdir "a\b"` は cmd でも PowerShell でも動き、途中のフォルダもまとめて作られる。
- ジャンクションとシンボリックリンクはたどらない（無限ループ対策）。
- tree 表示は Windows 標準の `tree` をそのまま使うので、`-Force` に関係なく `tree` の基準で表示される。
- 作成先に同名フォルダがあると、その行だけエラーになるが他の行は実行される。
- 同じ PC の中で構造をそのままコピーするだけなら `robocopy "D:\proj" "E:\new" /E /XF * /XJD` でも足りる。
- `treemk.ps1` は英字だけで書いてあるので、保存時の文字コードを気にせず使える。
