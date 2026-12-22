<#
.SYNOPSIS
    Kiểm tra dàn trang của bản PDF đã xuất (chế độ sách): đếm trang, tìm trang còn trống nhiều, ghép ảnh nhỏ các trang để xem nhanh.
.DESCRIPTION
    Script PowerShell thuần (System.Drawing), không dùng Python, không gọi extract_assets.exe. Chỉ đọc/ghi trong workspace.
    -Action PdfPageCount : đếm số trang của tệp PDF (-PdfPath).
    -Action Fill         : đọc work\...\page_N.png (-PagesDir) và liệt kê trang mà nội dung kết thúc cao hơn -Threshold % chiều cao
                           (trang gần trống ở cuối). Trang cuối của mỗi phần (trước trang bắt buộc sang mới) là bình thường.
    -Action Montage      : ghép các trang -PagesCsv (vd '52,53,54,55') thành một ảnh lưới 4 cột, lưu -OutPng.
    Ảnh trang lấy từ: pdf_fallback_tools.ps1 -Action RenderPages -PdfPath '<pdf>' -OutDir 'work\tp' -Pages '1-N'.
    Tương thích Windows PowerShell 5.1 và PowerShell 7+.
#>
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('PdfPageCount', 'Fill', 'Montage')]
    [string]$Action,

    [string]$PdfPath = '',
    [string]$PagesDir = 'work\tp',
    [ValidateRange(10, 99)]
    [int]$Threshold = 86,
    [string]$PagesCsv = '',
    [string]$OutPng = 'work\montage.png'
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path

function Resolve-InWorkspace([string]$p, [string]$what) {
    if ([string]::IsNullOrWhiteSpace($p)) { throw "ERROR: thieu tham so $what" }
    $full = if ([System.IO.Path]::IsPathRooted($p)) { [System.IO.Path]::GetFullPath($p) } else { [System.IO.Path]::GetFullPath((Join-Path $root $p)) }
    $prefix = $root.TrimEnd('\') + '\'
    if (-not $full.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "ERROR: $what nam ngoai workspace: $full"
    }
    return $full
}

switch ($Action) {
    'PdfPageCount' {
        $pdf = Resolve-InWorkspace $PdfPath '-PdfPath'
        if (-not (Test-Path -LiteralPath $pdf -PathType Leaf)) { throw "ERROR: khong thay tep PDF: $pdf" }
        $bytes = [System.IO.File]::ReadAllBytes($pdf)
        $text = [System.Text.Encoding]::GetEncoding(28591).GetString($bytes)
        $n = ([regex]::Matches($text, '/Type\s*/Page[^s]')).Count
        Write-Output "PDF pages: $n"
    }
    'Fill' {
        Add-Type -AssemblyName System.Drawing
        $dir = Resolve-InWorkspace $PagesDir '-PagesDir'
        $files = Get-ChildItem -LiteralPath $dir -Filter 'page_*.png' | Sort-Object { [int]($_.BaseName -replace '\D', '') }
        if (-not $files) { throw "ERROR: khong co page_N.png trong $dir" }
        $sparse = @()
        foreach ($f in $files) {
            $n = [int]($f.BaseName -replace '\D', '')
            $bmp = New-Object System.Drawing.Bitmap($f.FullName)
            try {
                $w = $bmp.Width; $h = $bmp.Height; $last = 0
                for ($y = $h - 1; $y -ge 0; $y -= 2) {
                    $hit = $false
                    for ($x = 0; $x -lt $w; $x += 6) {
                        $c = $bmp.GetPixel($x, $y)
                        if ($c.R -lt 235 -or $c.G -lt 235 -or $c.B -lt 235) { $hit = $true; break }
                    }
                    if ($hit) { $last = $y; break }
                }
            } finally { $bmp.Dispose() }
            $pct = [int](100 * $last / $h)
            if ($pct -lt $Threshold) { $sparse += ('{0}:{1}%' -f $n, $pct) }
        }
        Write-Output ('Pages scanned: {0} | Sparse (< {1}% filled): {2}' -f $files.Count, $Threshold, $(if ($sparse) { $sparse -join ' ' } else { 'none' }))
    }
    'Montage' {
        Add-Type -AssemblyName System.Drawing
        $dir = Resolve-InWorkspace $PagesDir '-PagesDir'
        $out = Resolve-InWorkspace $OutPng '-OutPng'
        $list = @($PagesCsv.Split(',') | Where-Object { $_.Trim() -ne '' } | ForEach-Object { [int]$_.Trim() })
        if ($list.Count -eq 0) { throw 'ERROR: -PagesCsv rong' }
        $cellW = 480; $cellH = 596
        $nc = [Math]::Min(4, $list.Count)
        $nr = [int][Math]::Ceiling($list.Count / $nc)
        $bmp = New-Object System.Drawing.Bitmap(($nc * $cellW), ($nr * $cellH))
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        try {
            $g.Clear([System.Drawing.Color]::Gray)
            $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $k = 0
            foreach ($p in $list) {
                $imgPath = Join-Path $dir ("page_{0}.png" -f $p)
                if (-not (Test-Path -LiteralPath $imgPath)) { throw "ERROR: khong thay $imgPath" }
                $im = [System.Drawing.Image]::FromFile($imgPath)
                try {
                    $x = ($k % $nc) * $cellW; $y = [int][Math]::Floor($k / $nc) * $cellH
                    $g.DrawImage($im, ($x + 2), ($y + 2), ($cellW - 4), ($cellH - 4))
                } finally { $im.Dispose() }
                $k++
            }
            $outDir = Split-Path -Parent $out
            if (-not (Test-Path -LiteralPath $outDir)) { New-Item -ItemType Directory -Path $outDir | Out-Null }
            $bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
        } finally { $g.Dispose(); $bmp.Dispose() }
        Write-Output "Montage saved -> $out ($($list.Count) pages)"
    }
}
