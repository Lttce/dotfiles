function treemk {
    <#
    .SYNOPSIS
        Prints mkdir commands that recreate a folder's subfolder structure.

    .DESCRIPTION
        Prints one line mkdir "relative\path" for every subfolder. The
        paths are relative to the source folder, so cd to the destination
        first and paste the lines into cmd or PowerShell. Nothing is created or changed.
        Junctions and symbolic links are not followed.

    .PARAMETER Path
        The source folder. Defaults to the current folder.

    .PARAMETER Force
        Include hidden and system folders in the mkdir lines.

    .EXAMPLE
        treemk

    .EXAMPLE
        treemk -Path D:\proj | clip
    #>
    [CmdletBinding()]
    param(
        [Parameter(Position = 0)]
        [string]$Path = '.',

        [switch]$Force
    )

    $root = (Resolve-Path -LiteralPath $Path -ErrorAction Stop).ProviderPath
    if (-not (Test-Path -LiteralPath $root -PathType Container)) {
        throw "Not a folder: $root"
    }
    $root = $root.TrimEnd('\')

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
