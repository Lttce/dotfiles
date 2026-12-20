function treemk {
    <#
    .SYNOPSIS
        Shows a folder tree, then prints mkdir commands for its subfolders.

    .DESCRIPTION
        Prints the output of "tree /A" for the folder, then one line
        mkdir "relative\path" for every subfolder. The paths are relative
        to the source folder, so cd to the destination first and paste the
        lines into cmd or PowerShell. Nothing is created or changed.
        Junctions and symbolic links are not followed.

    .PARAMETER Path
        The source folder. Defaults to the current folder.

    .PARAMETER NoTree
        Skip the tree display and print only the mkdir lines.

    .PARAMETER Force
        Include hidden and system folders in the mkdir lines.

    .EXAMPLE
        treemk

    .EXAMPLE
        treemk -Path D:\proj -NoTree | clip
    #>
    [CmdletBinding()]
    param(
        [Parameter(Position = 0)]
        [string]$Path = '.',

        [switch]$NoTree,

        [switch]$Force
    )

    $root = (Resolve-Path -LiteralPath $Path -ErrorAction Stop).ProviderPath
    if (-not (Test-Path -LiteralPath $root -PathType Container)) {
        throw "Not a folder: $root"
    }
    $root = $root.TrimEnd('\')

    if (-not $NoTree) {
        tree.com "$root\" /A
    }

    $walk = {
        param([string]$dir)
        Get-ChildItem -LiteralPath $dir -Directory -Force:$Force -ErrorAction SilentlyContinue |
            Where-Object { -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) } |
            Sort-Object Name |
            ForEach-Object {
                $rel = $_.FullName.Substring($root.Length).TrimStart('\', '/')
                "mkdir `"$rel`""
                & $walk $_.FullName
            }
    }
    & $walk $root
}
