> [!IMPORTANT]
> **Resmî olmayan Türkçe derleme.** Arke'nin geliştiricisi (Koimsurai) ile bir bağı yoktur ve onun tarafından onaylanmamıştır. Kâr amacı yoktur; Arke'ye resmî Türkçe geldiğinde bu projenin geliştirilmesi durdurulacaktır.
> **Unofficial Turkish build.** Not connected to or endorsed by Arke's developer (Koimsurai). Non-profit; work on it stops when Arke gets official Turkish.

## Türkçe

**Kurulum:** Aşağıdaki **`{KURULUM_ADI}`** dosyasını indirip çalıştırın. Program sizin için `C:\Users\<adınız>\AppData\Local\Programs\Arke` klasörüne kurulur (kurulumun ilk ekranında "tüm kullanıcılar" seçilirse `C:\Program Files\Arke`). Yönetici izni gerekmez.

- Windows SmartScreen bir uyarı gösterebilir: program imzasızdır. Uyarıdaki bilgi bağlantısına, sonra **Yine de çalıştır**'a tıklayın. İndirdiğiniz dosyayı aşağıdaki gibi doğrulayabilirsiniz.
- Bilgisayarınızda resmî Arke kuruluysa bu sürüm onun yerine kurulur; ayarlarınız korunur.
- Bu derleme kendini güncellemez; yeni sürümler bu sayfada yayımlanır.
- Kurulumun son sayfasından **Arke'yi varsayılan dosya yöneticisi yapma rehberini** açabilirsiniz.

**Doğrulama:**

```powershell
Get-FileHash .\{KURULUM_ADI}
gh attestation verify .\{KURULUM_ADI} -R {DEPO}
```

| Dosya | SHA-256 |
| --- | --- |
| `{KURULUM_ADI}` | `{KURULUM_OZET}` |
| `arke.exe` (kurulumun içindeki program) | `{EXE_OZET}` |

**Neyden derlendi:** [Koimsurai/Arke](https://github.com/Koimsurai/Arke) `v{SURUM}` etiketi, commit [`{ARKE_COMMIT_KISA}`](https://github.com/Koimsurai/Arke/commit/{ARKE_COMMIT}), üzerine bu depodaki `arke-turkce.patch` (Türkçe metinler) ve `kurulum/kurulum-tr.patch` (kurulum programı). Derleme adımlarının tamamı: [bu çalıştırma]({DERLEME}). Ayrıntılar `KAYNAK.txt` dosyasında ve [README](https://github.com/{DEPO}#readme)'de.

**Hata ve öneriler:** bilgi@gerekendijital.com · [Issues](https://github.com/{DEPO}/issues)

## English

**Install:** download and run **`{KURULUM_ADI}`** below. It installs to `C:\Users\<you>\AppData\Local\Programs\Arke` (or `C:\Program Files\Arke` if you choose "all users" on the first screen), without administrator approval.

- Windows SmartScreen may warn, as the program is unsigned: click the more-info link, then **Run anyway**. You can verify the download as shown above.
- If official Arke is installed, this build takes its place; your settings are kept.
- This build does not update itself; new versions are published on this page.
- The last page of setup can open the **guide to making Arke the default file manager**.

**Built from:** [Koimsurai/Arke](https://github.com/Koimsurai/Arke) tag `v{SURUM}`, commit [`{ARKE_COMMIT_KISA}`](https://github.com/Koimsurai/Arke/commit/{ARKE_COMMIT}), with this repository's `arke-turkce.patch` (Turkish texts) and `kurulum/kurulum-tr.patch` (installer). Every build step: [this run]({DERLEME}). License: GNU AGPL-3.0-only (Arke © 2026 Koimsurai).
