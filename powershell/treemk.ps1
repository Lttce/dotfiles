function treemk {
    <#
    .SYNOPSIS
        Prints mkdir commands that recreate a folder's subfolder structure.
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
