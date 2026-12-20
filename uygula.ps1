<#
.SYNOPSIS
    Arke Türkçe dil desteğini bir Arke kaynak klasörüne uygular.

.DESCRIPTION
    Önce arke-turkce.patch yamasını "git apply" ile uygulamayı dener; bu, Arke'nin farklı bir
    sürümünde de çalışabilir. Git yoksa ya da yama uymuyorsa ve Arke 0.14.1 ise "dosyalar"
    klasöründeki hazır dosyaları kopyalar.

.EXAMPLE
    .\uygula.ps1 -ArkeYolu "C:\Users\Ad\Documents\Projeler\Arke-main"
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ArkeYolu
)

$ErrorActionPreference = 'Stop'
$paket = $PSScriptRoot
$yama = Join-Path $paket 'arke-turkce.patch'
$dosyalar = Join-Path $paket 'dosyalar'

$ArkeYolu = (Resolve-Path -LiteralPath $ArkeYolu).Path
$cargo = Join-Path $ArkeYolu 'Cargo.toml'
$dilListesi = Join-Path $ArkeYolu 'crates\lang\src\lib.rs'
if (-not (Test-Path -LiteralPath $cargo) -or -not (Test-Path -LiteralPath $dilListesi)) {
    throw "Bu bir Arke kaynak klasörü gibi görünmüyor: $ArkeYolu"
}

if (Select-String -LiteralPath $dilListesi -Pattern 'code: "tr"' -SimpleMatch -Quiet) {
    Write-Host 'Türkçe zaten ekli görünüyor (crates\lang\src\lib.rs içinde code: "tr" var). Hiçbir şey değiştirilmedi.'
    exit 0
}

$surum = (Select-String -LiteralPath $cargo -Pattern '^version = "([^"]+)"' | Select-Object -First 1).Matches[0].Groups[1].Value
Write-Host "Arke sürümü: $surum"

$git = Get-Command git -ErrorAction SilentlyContinue
if ($null -ne $git) {
    Push-Location -LiteralPath $ArkeYolu
    try {
        & git -c core.autocrlf=false apply --check $yama
        if ($LASTEXITCODE -eq 0) {
            & git -c core.autocrlf=false apply $yama
            if ($LASTEXITCODE -ne 0) { throw 'git apply başarısız oldu.' }
            Write-Host 'Yama uygulandı (git apply). Türkçe dil desteği eklendi.'
            exit 0
        }
        Write-Host 'Yama bu kaynak koduna doğrudan uymuyor.'
    }
    finally {
        Pop-Location
    }
}

if ($surum -ne '0.14.1') {
    throw "Hazır dosyalar Arke 0.14.1 içindir; bu klasör $surum. Yama da uymadığı için dosyalar üzerine yazılmadı. README.md içindeki 'Başka bir Arke sürümü' bölümüne bakın."
}

Get-ChildItem -LiteralPath $dosyalar -Recurse -File | ForEach-Object {
    $goreli = $_.FullName.Substring($dosyalar.Length + 1)
    $hedef = Join-Path $ArkeYolu $goreli
    Copy-Item -LiteralPath $_.FullName -Destination $hedef -Force
    Write-Host "  kopyalandı: $goreli"
}
Write-Host 'Türkçe dil desteği eklendi (dosyalar kopyalandı).'
