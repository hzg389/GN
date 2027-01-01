<# : cmd part (for PowerShell this line opens a comment)
@echo off
cd /d "%~dp0"
set "JOIN_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ((Get-Content -LiteralPath '%~f0' -Encoding UTF8) -join [char]10)"
echo.
pause
exit /b
#>

$ErrorActionPreference = 'Stop'
function T([string]$s) { return [regex]::Unescape($s) }
$dir = $env:JOIN_DIR
$out = 'Nostalgia_V166_GitHub_Upload_Set_v2(1).zip'
$total = 238509424
$hash = '587358091502C4AC866800603471917E940543BF7CE17014C5144E8F3A142DBB'
$parts = @(
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part01of10', 25165824, 'AFA6837F503D13262A232F32441C3297AF7E7A1EDBE3E07FE42CDAB314C4D67D'),
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part02of10', 25165824, 'AB7B6F1970C4B5CB659EFB2379CF053EC4B440747D0242851B7681E057AA28BB'),
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part03of10', 25165824, '347341415E47626880FDE58D5BBD4FA118D45D9E97376E83D59EFA2723653958'),
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part04of10', 25165824, '5A5F79AEBB7A1157236FE1BD63E7C5D1775E752E34B5A2C2C4CB7319BF984B6B'),
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part05of10', 25165824, '6E3206642034AFD5BF41AC8BCD8EA24E12B98ECE7D496B68879572861C742F6F'),
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part06of10', 25165824, '134DF1F690462E527C89D631B35E2CEA4682DCF67376AB78FA29E958BD816D96'),
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part07of10', 25165824, 'EAC40FBE0772B4C93D8B293BCEA3738F1980969FDF4E6E4986CE86441FC096FE'),
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part08of10', 25165824, 'F569B8C94659315087445692451978D0FA9952C270A3558DD4541353770683B7'),
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part09of10', 25165824, '9399F3DCA3F86911B3BA9608FAF84ADDE6D5460ECA8FB7580153C72F893DC9B9'),
    @('Nostalgia_V166_GitHub_Upload_Set_v2(1).zip.part10of10', 12017008, 'C469AF9AA03233E83B884493607CBB1750628AE05190A3E2EAB2A0472EBBB126')
)
Write-Host ((T '\u6b63\u5728\u68c0\u67e5 10 \u4efd\u6587\u4ef6'))
$bad = @()
foreach ($p in $parts) {
    $f = Join-Path $dir $p[0]
    if (-not (Test-Path -LiteralPath $f)) { $bad += ((T '\u7f3a\u8fd9\u4e00\u4efd\uff08\u8bf7\u4e0b\u8f7d\u5230\u8fd9\u4e2a\u6587\u4ef6\u5939\uff09  ') + $p[0]); continue }
    if ((Get-Item -LiteralPath $f).Length -ne $p[1] -or (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash -ne $p[2]) { $bad += ((T '\u8fd9\u4e00\u4efd\u574f\u4e86\uff08\u8bf7\u5220\u6389\u540e\u91cd\u65b0\u4e0b\u8f7d\uff09  ') + $p[0]) }
}
if ($bad.Count -gt 0) { foreach ($b in $bad) { Write-Host ('   ' + $b) }; Write-Host ((T '\u5f04\u597d\u4e0a\u9762\u8fd9\u51e0\u4efd\u540e\uff0c\u518d\u53cc\u51fb\u4e00\u6b21\u8fd9\u4e2a\u6587\u4ef6\u3002')); exit 1 }
$target = Join-Path $dir $out
$w = [System.IO.File]::Create($target)
try { foreach ($p in $parts) { $r = [System.IO.File]::OpenRead((Join-Path $dir $p[0])); try { $r.CopyTo($w) } finally { $r.Close() } } } finally { $w.Close() }
if ((Get-Item -LiteralPath $target).Length -ne $total -or (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash -ne $hash) { Write-Host ((T '\u5408\u8d77\u6765\u4ee5\u540e\u4e0d\u5bf9\uff0c\u8bf7\u628a\u8fd9\u4e2a\u6587\u4ef6\u5939\u7684\u622a\u56fe\u53d1\u7ed9 Claude\u3002')); exit 2 }
Write-Host ((T '\u5408\u5e76\u597d\u4e86\uff0c\u54c8\u5e0c\u4e5f\u5bf9  ') + $out)
Write-Host ((T '\u5206\u5377\u6587\u4ef6\u53ef\u4ee5\u5220\u6389\u4e86\u3002'))
