<#
.SYNOPSIS
    Arke'nin Türkçe, resmî olmayan derlemesini ve kurulum programını üretir.
    Builds the unofficial Turkish build of Arke and its installer.

.DESCRIPTION
    GitHub Actions (.github/workflows/derleme.yml) bu betiği çalıştırır; aynı betik yerelde de
    çalıştırılabilir. Adımlar:
      1. Türkçe dil yamasını (arke-turkce.patch) uygular (uygula.ps1).
      2. Kurulum programı değişikliklerini (kurulum/kurulum-tr.patch) uygular.
      3. Arke'yi derler: cargo build --release --locked --bin arke (güncelleme denetimi kapalı).
      4. LICENSE, NOTICE, KAYNAK.txt, ONCE-OKUYUN.txt ve varsayılan dosya yöneticisi rehberini
         kurulum programının yanına koyar.
      5. Inno Setup ile kurulum programını derler.
      6. SHA-256 özetlerini SHA256SUMS.txt dosyasına yazar.

.PARAMETER ArkeYolu
    Arke 0.14.1 kaynak kodunun klasörü.
.PARAMETER Cikti
    Çıktı klasörü (yoksa oluşturulur).
.PARAMETER HazirExe
    Yalnızca yerel deneme için: derlemeyi atlayıp bu arke.exe'yi kullanır.
.PARAMETER ISCC
    Inno Setup derleyicisinin (ISCC.exe) yolu. Verilmezse ISCC ortam değişkenine ve Inno Setup'ın
    olağan kurulum yerlerine bakılır.

.EXAMPLE
    .\kurulum\derle.ps1 -ArkeYolu ..\Arke -Cikti .\dist
#>
param(
    [Parameter(Mandatory = $true)][string]$ArkeYolu,
    [Parameter(Mandatory = $true)][string]$Cikti,
    [string]$HazirExe,
    [string]$ISCC
)

$ErrorActionPreference = 'Stop'
$utf8Bom = New-Object System.Text.UTF8Encoding $true

$paket = Split-Path -Parent $PSScriptRoot
$kurulum = $PSScriptRoot
$ArkeYolu = (Resolve-Path -LiteralPath $ArkeYolu).Path
New-Item -ItemType Directory -Force -Path $Cikti | Out-Null
$Cikti = (Resolve-Path -LiteralPath $Cikti).Path

function Get-Sha256([string]$Yol) {
    (Get-FileHash -LiteralPath $Yol -Algorithm SHA256).Hash.ToLowerInvariant()
}

function Invoke-Komut([string]$Ad, [scriptblock]$Komut) {
    & $Komut
    if ($LASTEXITCODE -ne 0) { throw "$Ad başarısız oldu (çıkış kodu $LASTEXITCODE)." }
}

# --- Sürüm -------------------------------------------------------------------------------
$cargoToml = Join-Path $ArkeYolu 'Cargo.toml'
$surum = (Select-String -LiteralPath $cargoToml -Pattern '^version = "([^"]+)"' |
    Select-Object -First 1).Matches[0].Groups[1].Value
if ($surum -ne '0.14.1') {
    throw "Bu paket Arke 0.14.1 içindir; bulunan sürüm: $surum"
}
Write-Host "Arke sürümü: $surum"

# --- 1. Türkçe dil yaması ---------------------------------------------------------------------
& (Join-Path $paket 'uygula.ps1') -ArkeYolu $ArkeYolu
if (-not $?) { throw 'uygula.ps1 başarısız oldu.' }

# --- 2. Kurulum programı değişiklikleri -------------------------------------------------------
$iss = Join-Path $ArkeYolu 'installer\arke.iss'
if (Select-String -LiteralPath $iss -Pattern 'TrFiles' -SimpleMatch -Quiet) {
    Write-Host 'Kurulum programı değişiklikleri zaten uygulanmış.'
} else {
    $kurulumYamasi = Join-Path $kurulum 'kurulum-tr.patch'
    Push-Location -LiteralPath $ArkeYolu
    try {
        Invoke-Komut 'git apply (kurulum-tr.patch)' { git -c core.autocrlf=false apply $kurulumYamasi }
    } finally {
        Pop-Location
    }
    Write-Host 'Kurulum programı değişiklikleri uygulandı.'
}

# --- 3. Derleme --------------------------------------------------------------------------------
if ($HazirExe) {
    $exe = (Resolve-Path -LiteralPath $HazirExe).Path
    Write-Host "Derleme atlandı, hazır exe kullanılıyor: $exe"
    $rustc = 'yerel deneme: hazır exe kullanıldı / local test: prebuilt exe'
} else {
    # Boş ARKE_RELEASES_REPO: güncelleme denetimi kapalı (bu derleme resmî güncellemeleri almaz).
    $env:ARKE_RELEASES_REPO = ''
    Push-Location -LiteralPath $ArkeYolu
    try {
        $rustc = (rustc --version).Trim()
        Invoke-Komut 'cargo build' { cargo build --release --locked --bin arke }
    } finally {
        Pop-Location
    }
    $hedef = if ($env:CARGO_TARGET_DIR) { $env:CARGO_TARGET_DIR } else { Join-Path $ArkeYolu 'target' }
    $exe = Join-Path $hedef 'release\arke.exe'
}
if (-not (Test-Path -LiteralPath $exe)) { throw "arke.exe bulunamadı: $exe" }
Copy-Item -LiteralPath $exe -Destination (Join-Path $Cikti 'arke.exe') -Force
$exeOzet = Get-Sha256 (Join-Path $Cikti 'arke.exe')
Write-Host "arke.exe SHA-256: $exeOzet"

# --- 4. Kurulumla gelen dosyalar ---------------------------------------------------------------
$ek = Join-Path $Cikti 'kurulum-dosyalari'
New-Item -ItemType Directory -Force -Path $ek | Out-Null
Copy-Item -LiteralPath (Join-Path $ArkeYolu 'LICENSE') -Destination $ek -Force
Copy-Item -LiteralPath (Join-Path $ArkeYolu 'NOTICE') -Destination $ek -Force
Copy-Item -LiteralPath (Join-Path $kurulum 'ONCE-OKUYUN.txt') -Destination $ek -Force
Copy-Item -LiteralPath (Join-Path $kurulum 'Varsayilan-dosya-yoneticisi.html') -Destination $ek -Force

# Kaynak bilgileri: GitHub Actions'ta ortam değişkenlerinden, yerelde git'ten (varsa).
function Get-Commit([string]$Klasor) {
    if (Test-Path -LiteralPath (Join-Path $Klasor '.git')) {
        $c = git -C $Klasor rev-parse HEAD 2>$null
        if ($LASTEXITCODE -eq 0 -and $c) { return $c.Trim() }
    }
    return $null
}
$arkeCommit = $env:ARKE_KAYNAK_COMMIT
if (-not $arkeCommit) { $arkeCommit = Get-Commit $ArkeYolu }
if (-not $arkeCommit) { $arkeCommit = 'bilinmiyor (yerel kopya) / unknown (local copy)' }
$paketCommit = $env:GITHUB_SHA
if (-not $paketCommit) { $paketCommit = Get-Commit $paket }
if (-not $paketCommit) { $paketCommit = 'bilinmiyor (yerel kopya) / unknown (local copy)' }
$paketDepo = if ($env:GITHUB_REPOSITORY) { "https://github.com/$($env:GITHUB_REPOSITORY)" } else { 'https://github.com/garaceket/Arke-TR-Dil-Destegi' }
$derleme = if ($env:GITHUB_RUN_ID) {
    "$($env:GITHUB_SERVER_URL)/$($env:GITHUB_REPOSITORY)/actions/runs/$($env:GITHUB_RUN_ID)"
} else {
    'yerel derleme (GitHub Actions değil) / local build (not GitHub Actions)'
}
$dilYamasiOzet = Get-Sha256 (Join-Path $paket 'arke-turkce.patch')
$kurulumYamasiOzet = Get-Sha256 (Join-Path $kurulum 'kurulum-tr.patch')
$tarih = (Get-Date).ToUniversalTime().ToString('yyyy-MM-dd HH:mm') + ' UTC'

$kaynak = @"
Arke $surum - Türkçe, resmî olmayan derleme / Turkish, unofficial build
=========================================================================

TR: Bu program, Arke dosya yöneticisinin RESMÎ OLMAYAN Türkçe derlemesidir. Arke'nin
    geliştiricisi (Koimsurai) ile bir bağı yoktur ve onun tarafından onaylanmamıştır.
    Kâr amacı yoktur. Arke'ye resmî Türkçe geldiğinde bu derlemenin geliştirilmesi durdurulacaktır.
EN: This program is an UNOFFICIAL Turkish build of the Arke file manager. It has no connection
    to Arke's developer (Koimsurai) and is not endorsed by them. It is non-profit. Work on it
    stops when Arke gets official Turkish.

Neyden derlendi / Built from
----------------------------
Arke kaynak kodu / Arke source code
    https://github.com/Koimsurai/Arke
    etiket / tag: v$surum
    commit: $arkeCommit
Türkçe paket / Turkish package
    $paketDepo
    commit: $paketCommit
Uygulanan yamalar / Patches applied
    arke-turkce.patch        SHA-256 $dilYamasiOzet
    kurulum/kurulum-tr.patch SHA-256 $kurulumYamasiOzet
Derleme / Build
    $derleme
    tarih / date: $tarih
    $rustc
    komut / command: cargo build --release --locked --bin arke (ARKE_RELEASES_REPO boş / empty)

arke.exe SHA-256
    $exeOzet

Doğrulama / Verify
    Get-FileHash "<Arke klasörü / Arke folder>\arke.exe"
    gh attestation verify "<Arke klasörü / Arke folder>\arke.exe" -R garaceket/Arke-TR-Dil-Destegi

Lisans / License
    GNU Affero General Public License 3.0 (yalnızca / only): LICENSE
    Arke (C) 2026 Koimsurai: NOTICE
    Bu derleme, Arke $surum kaynak kodunun DEĞİŞTİRİLMİŞ hâlidir; değişiklikler yukarıdaki iki
    yamadadır. / This build is a MODIFIED version of the Arke $surum source code; the changes
    are the two patches above.

İletişim / Contact
    bilgi@gerekendijital.com
    https://github.com/garaceket

"@
[System.IO.File]::WriteAllText((Join-Path $ek 'KAYNAK.txt'), ($kaynak -replace "`r?`n", "`r`n"), $utf8Bom)

# --- 5. Kurulum programı -----------------------------------------------------------------------
if (-not $ISCC) { $ISCC = $env:ISCC }
if (-not $ISCC) {
    $adaylar = @(
        (Join-Path ${env:ProgramFiles(x86)} 'Inno Setup 6\ISCC.exe'),
        (Join-Path $env:ProgramFiles 'Inno Setup 6\ISCC.exe'),
        (Join-Path $env:LOCALAPPDATA 'Programs\Inno Setup 6\ISCC.exe')
    )
    $ISCC = $adaylar | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -First 1
}
if (-not $ISCC -or -not (Test-Path -LiteralPath $ISCC)) { throw 'Inno Setup (ISCC.exe) bulunamadı.' }
Write-Host "Inno Setup: $ISCC"
Invoke-Komut 'Inno Setup' {
    & $ISCC /Q "/DAppVersion=$surum" '/DArch=x64' "/DSourceExe=$(Join-Path $Cikti 'arke.exe')" "/DTrFiles=$ek" "/O$Cikti" $iss
}
$kurulumAdi = "arke-$surum-tr-setup.exe"
$kurulumExe = Join-Path $Cikti $kurulumAdi
if (-not (Test-Path -LiteralPath $kurulumExe)) { throw "$kurulumAdi oluşmadı." }
Copy-Item -LiteralPath (Join-Path $ek 'KAYNAK.txt') -Destination $Cikti -Force

# --- 6. SHA-256 --------------------------------------------------------------------------------
$kurulumOzet = Get-Sha256 $kurulumExe
$ozetler = @"
# SHA-256 - Arke $surum, Türkçe, resmî olmayan derleme / Turkish, unofficial build
# Denetlemek için / To check: Get-FileHash .\$kurulumAdi
# arke.exe: kurulumun içindeki ve kurulduktan sonra Arke klasöründeki program
#           the program inside the installer and in the Arke folder after installing
$kurulumOzet  $kurulumAdi
$exeOzet  arke.exe
"@
[System.IO.File]::WriteAllText((Join-Path $Cikti 'SHA256SUMS.txt'), ($ozetler -replace "`r?`n", "`r`n"), (New-Object System.Text.UTF8Encoding $false))

# --- 7. Sürüm notları (GitHub Release metni) -------------------------------------------------------
$depoAdi = if ($env:GITHUB_REPOSITORY) { $env:GITHUB_REPOSITORY } else { 'garaceket/Arke-TR-Dil-Destegi' }
$commitKisa = if ($arkeCommit -match '^[0-9a-f]{40}$') { $arkeCommit.Substring(0, 8) } else { $arkeCommit }
$notlar = [System.IO.File]::ReadAllText((Join-Path $kurulum 'surum-notlari.md'), [System.Text.Encoding]::UTF8)
$degerler = [ordered]@{
    '{KURULUM_ADI}' = $kurulumAdi; '{KURULUM_OZET}' = $kurulumOzet; '{EXE_OZET}' = $exeOzet
    '{SURUM}' = $surum; '{ARKE_COMMIT_KISA}' = $commitKisa; '{ARKE_COMMIT}' = $arkeCommit
    '{DEPO}' = $depoAdi; '{DERLEME}' = $derleme
}
foreach ($anahtar in $degerler.Keys) { $notlar = $notlar.Replace($anahtar, $degerler[$anahtar]) }
if ($notlar -match '\{[A-Z_]+\}') { throw "Sürüm notlarında doldurulmamış alan kaldı: $($Matches[0])" }
[System.IO.File]::WriteAllText((Join-Path $Cikti 'SURUM-NOTLARI.md'), $notlar, (New-Object System.Text.UTF8Encoding $false))

Write-Host ''
Write-Host "Hazır / Done: $kurulumExe"
Write-Host "  $kurulumAdi SHA-256: $kurulumOzet"
Write-Host "  arke.exe SHA-256:    $exeOzet"
