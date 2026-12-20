# Arke Türkçe Dil Desteği

**Türkçe** · [English](README.en.md)

[Arke](https://github.com/Koimsurai/Arke) dosya yöneticisi için **resmî olmayan** Türkçe çeviri
ve bu çeviriyle derlenmiş, kurulması kolay bir Arke. Arke arayüzündeki **2029 metnin tamamı**
Türkçeye çevrildi: menüler, Ayarlar, dosya işlemleri, hata mesajları, önizleme, arama, ağ
bağlantıları (SMB, SFTP, WebDAV, FTP), arşivler, Geri Dönüşüm Kutusu, karşılama sayfası ve
güncellemeler.

> [!IMPORTANT]
> - Bu proje **Arke'nin resmî bir parçası değildir**. Arke'nin geliştiricisi (Koimsurai) ile bir
>   bağı yoktur ve onun tarafından onaylanmamıştır.
> - Çeviri **yapay zekâ ile yapılmıştır** (Anthropic'in Claude modeli, Claude Code üzerinden).
>   Otomatik denetimlerden geçti ve ekranda kısmen kontrol edildi, ama metinlerin tamamını henüz
>   bir insan satır satır okumadı ([Bilinen sınırlar](#bilinen-sınırlar)).
> - **Arke 0.14.1** kaynak koduna göre hazırlandı.
> - Kâr amacı yoktur. Arke'ye resmî Türkçe geldiğinde bu projenin geliştirilmesi durdurulacaktır.

## İçindekiler

- [İndir ve kur](#indir-ve-kur)
- [Arke'yi varsayılan dosya yöneticisi yapma](#arkeyi-varsayılan-dosya-yöneticisi-yapma)
- [Kurulum klasörü ve resmî Arke ile birlikte kullanma](#kurulum-klasörü-ve-resmî-arke-ile-birlikte-kullanma)
- [Bu proje neden var?](#bu-proje-neden-var)
- [İndirdiğiniz dosyayı doğrulama](#indirdiğiniz-dosyayı-doğrulama)
- [Kurulum dosyası nasıl derleniyor?](#kurulum-dosyası-nasıl-derleniyor)
- [Kaynaktan kendiniz derlemek](#kaynaktan-kendiniz-derlemek)
- [Çeviri nasıl yapıldı](#çeviri-nasıl-yapıldı)
- [Yapılan denetimler ve sonuçları](#yapılan-denetimler-ve-sonuçları)
- [Bilinen sınırlar](#bilinen-sınırlar)
- [Çeviri kararları](#çeviri-kararları)
- [Arke'nin başka bir sürümü için](#arkenin-başka-bir-sürümü-için)
- [Depodaki dosyalar](#depodaki-dosyalar)
- [İletişim ve hata bildirme](#iletişim-ve-hata-bildirme)
- [Lisans ve atıf](#lisans-ve-atıf)

<a id="indir-ve-kur"></a>

## İndir ve kur

Hiçbir derleme aracı kurmanız gerekmez.

1. [**Releases**](https://github.com/garaceket/Arke-TR-Dil-Destegi/releases/latest) sayfasından
   **`arke-0.14.1-tr-setup.exe`** dosyasını indirin.
2. Dosyayı çalıştırın. Program imzasız olduğu için Windows SmartScreen bir uyarı gösterebilir:
   uyarıdaki bilgi bağlantısına, sonra **Yine de çalıştır**'a tıklayın. İsterseniz önce
   [dosyayı doğrulayın](#indirdiğiniz-dosyayı-doğrulama).
3. İlk ekranda kurulum biçimini seçin:
   - **Yalnızca geçerli kullanıcı için** (önerilir, yönetici izni istemez):
     `C:\Users\<adınız>\AppData\Local\Programs\Arke`
   - **Tüm kullanıcılar için** (yönetici izni ister): `C:\Program Files\Arke`
4. Kurulum önce bu derlemenin ne olduğunu anlatan bir bilgi sayfası gösterir, sonra kurulum
   yerini sorar. Önerilen yeri değiştirmemenizi tavsiye ederiz.
5. Son sayfada Arke'yi hemen çalıştırma ve **Arke'yi varsayılan dosya yöneticisi yapma
   rehberini aç** seçenekleri vardır.

Windows'unuzun dili Türkçeyse Arke kendiliğinden Türkçe açılır. Değilse **Settings › General ›
Language** listesinden **Türkçe**'yi seçin.

**Kaldırmak için:** Windows Ayarlar › Uygulamalar › **Arke (Türkçe, resmî olmayan derleme)** ›
Kaldır. Kaldırıcı ayarlarınızı saklamak isteyip istemediğinizi sorar.

Kurulumla birlikte Arke'nin klasörüne şunlar da konur: `LICENSE` (lisans), `NOTICE` (Arke'nin
telif bildirimi), `KAYNAK.txt` (bu kopyanın tam olarak hangi koddan derlendiği), `ONCE-OKUYUN.txt`
ve `Varsayilan-dosya-yoneticisi.html` (rehber).

## Arke'yi varsayılan dosya yöneticisi yapma

Arke'de bunun için hazır bir ayar var; Windows'ta ayrıca bir şey değiştirmeniz gerekmez ve
istediğiniz zaman geri alabilirsiniz. Aynı rehber kurulumun son sayfasından da açılabilir.

**Açmak:**

1. Arke'yi açın ve sol alttaki **Ayarlar**'a tıklayın.
2. Soldaki listeden **Tümleştirme** sayfasını seçin.
3. **Windows** bölümündeki **Klasörleri Arke'de aç** anahtarını açın. Artık diğer programların
   açtığı klasörler, "Klasörde göster" dahil, Arke'de açılır.
4. İsterseniz hemen altındaki **Win+E ve Dosya Gezgini simgesi de Arke'yi açar** seçeneğini de
   açın. Bunun çalışması için **Ayarlar › Genel**'deki **Pencereler kapatıldıktan sonra çalışmaya
   devam et** açık olmalıdır (varsayılan olarak açıktır).
5. Görev çubuğu: Dosya Gezgini simgesine sağ tıklayıp **Görev çubuğundan kaldır**'ı seçin; Arke
   açıkken görev çubuğundaki simgesine sağ tıklayıp **Görev çubuğuna sabitle**'yi seçin.

Yönetici olarak çalışan programlar (örneğin Görev Yöneticisi) yine Dosya Gezgini'ni açar. Arke
gerekirse aynı yerde bunun için bir **Düzelt** düğmesi gösterir; bir kez yönetici izni ister.

**Geri almak:**

- Aynı anahtarı kapatın. Arke, Windows'un önceki ayarlarını olduğu gibi geri yükler.
- Arke'yi Windows Ayarlar › Uygulamalar'dan kaldırırsanız kaldırıcı bu ayarı da geri alır.
- Arke açılmıyor ve klasörler de açılmıyorsa, PowerShell'de şu komut klasörleri Dosya Gezgini'ne
  geri verir (tüm kullanıcılar için kurduysanız yol `C:\Program Files\Arke\arke.exe` olur):

  ```powershell
  & "$env:LOCALAPPDATA\Programs\Arke\arke.exe" --restore-explorer
  ```

## Kurulum klasörü ve resmî Arke ile birlikte kullanma

> [!WARNING]
> **Arke'nin klasörünü taşımayın, yeniden adlandırmayın veya elle silmeyin.**
> "Klasörleri Arke'de aç" açıkken Windows, Arke'nin tam adresini kaydeder (örneğin
> `C:\Users\<adınız>\AppData\Local\Programs\Arke\arke.exe`). Program o adreste bulunmazsa diğer
> programlardan açılan klasörler açılmayabilir. Kurulum programı Arke'yi bu yüzden kalıcı bir
> klasöre koyar. Arke'yi kaldırmak istediğinizde Windows Ayarlar › Uygulamalar'ı kullanın: kaldırıcı
> önce bu ayarı geri alır. Arke'yi bir şekilde başka bir yere taşıdıysanız, yeni yerinden bir kez
> açtığınızda kaydı kendisi düzeltir.

**Resmî Arke ile çakışma:**

- Bu kurulum resmî Arke ile **aynı kurulum kimliğini ve aynı klasörü** kullanır. Bilgisayarınızda
  resmî Arke kuruluysa bu derleme **onun yerine geçer**; ikisi aynı anda kurulu olmaz. Ayarlarınız,
  sabitlediğiniz klasörler ve çalışma alanlarınız korunur.
- Bunu bilerek böyle yaptık: iki ayrı kurulum aynı ayar klasörünü paylaşırdı ve birini kaldırmak
  diğerinin ayarlarını ve "Klasörleri Arke'de aç" ayarını bozabilirdi.
- **Resmî Arke'ye dönmek için** resmî kurulum programını çalıştırmanız yeterli; o da bu derlemenin
  yerine geçer. Resmî Arke'ye Türkçe geldiğinde yapmanız gereken tek şey budur.
- Bilgisayarınızda resmî Arke'nin **daha yeni** bir sürümü varsa, bu kurulum onu 0.14.1'e
  döndürür. O durumda yeni sürümün Türkçe derlemesi çıkana kadar resmî sürümde kalmanızı öneririz.
- Bu derleme **kendini güncellemez** (güncelleme denetimi kapalı derlenir). Yeni Türkçe sürümler
  [Releases](https://github.com/garaceket/Arke-TR-Dil-Destegi/releases) sayfasında yayımlanır.
- Resmî Arke'nin kurulum gerektirmeyen tek exe'sini ayrıca çalıştırıp onda da "Klasörleri Arke'de
  aç"ı açarsanız, klasörler bu ayarı **en son açan kopyada** açılır.

## Bu proje neden var?

Arke'yi çok seviyoruz: hızlı, özenle yazılmış ve kullanması keyifli bir dosya yöneticisi. Ama
Türkçe desteği yok. Bu projeyi, Arke'yi Türkçe kullanmak isteyen herkes yararlansın diye
hazırladık.

- **Kâr amacı yoktur.** Bu projeden hiçbir gelir elde edilmez; bağış veya ücret istenmez.
- **Geçicidir.** Arke'ye resmî Türkçe desteği geldiğinde bu projenin geliştirilmesi
  durdurulacak ve kullanıcılar resmî sürüme yönlendirilecektir.
- **Arke'nin geliştiricisini tebrik ediyor ve emeğini takdir ediyoruz.** Arke'nin tüm emeği ve
  hakları Koimsurai'ye aittir; bu projenin payı yalnızca çeviri ve derlemedir.
- **Yasa dışı bir şey yapmak istemiyoruz; amacımız yalnızca kullanıcı yararıdır.** Arke, kodun
  değiştirilip paylaşılmasına izin veren GNU AGPL-3.0 lisansıyla yayımlanıyor. Lisansın
  şartlarına uyuyoruz: kaynak kodu açık, lisans ve telif bildirimi programın yanında, neyin
  değiştirildiği ve hangi koddan derlendiği açıkça yazılı, "Arke" adı yalnızca hangi programın
  çevirisi olduğunu belirtmek için kullanılıyor.
- Arke'nin geliştiricisi şu an dışarıdan kod ve çeviri kabul etmiyor
  ([CONTRIBUTING.md](https://github.com/Koimsurai/Arke/blob/main/CONTRIBUTING.md)); bu yüzden
  çeviri ayrı bir proje olarak duruyor. Geliştiricinin bu projeyle ilgili bir isteği veya itirazı
  olursa [bize ulaşmasını](#iletişim-ve-hata-bildirme) rica ederiz; hemen dikkate alırız.

<a id="indirdiğiniz-dosyayı-doğrulama"></a>

## İndirdiğiniz dosyayı doğrulama

Program imzasız olduğu için, indirdiğiniz dosyanın gerçekten bu depodan çıktığını iki yolla
denetleyebilirsiniz.

**1. SHA-256 özeti (parmak izi).** Her sürümde `SHA256SUMS.txt` dosyası ve sürüm notlarında bir
tablo vardır. PowerShell'de:

```powershell
Get-FileHash .\arke-0.14.1-tr-setup.exe
```

Çıkan değer sürüm sayfasındakiyle aynı olmalıdır. Kurulumdan sonra Arke'nin klasöründeki
`arke.exe` için aynı denetimi yapabilirsiniz; değeri `KAYNAK.txt` ve `SHA256SUMS.txt` içinde yazar.

**2. Derleme kanıtı (build provenance).** Her sürümün exe'leri için GitHub'da bir kanıt kaydı
oluşturulur. [GitHub CLI](https://cli.github.com) kuruluysa:

```powershell
gh attestation verify .\arke-0.14.1-tr-setup.exe -R garaceket/Arke-TR-Dil-Destegi
```

```powershell
gh attestation verify "$env:LOCALAPPDATA\Programs\Arke\arke.exe" -R garaceket/Arke-TR-Dil-Destegi
```

Bu komut, dosyanın bu depodaki [derleme iş akışı](.github/workflows/derleme.yml) tarafından,
GitHub'ın sunucusunda ve belirli bir commit'ten derlendiğini doğrular. Kodun ne yaptığını ise
doğrulamaz; onun için kodun kendisi açıktır: Arke'nin kaynak kodu ve bu depodaki iki yama.

## Kurulum dosyası nasıl derleniyor?

Sürümlerdeki kurulum dosyası kimsenin kendi bilgisayarında değil, **GitHub Actions** ile
GitHub'ın Windows sunucusunda, herkesin görebildiği adımlarla derlenir. Her çalıştırmanın tam
kaydı deponun [Actions](https://github.com/garaceket/Arke-TR-Dil-Destegi/actions) sekmesinde
durur. Adımlar ([`.github/workflows/derleme.yml`](.github/workflows/derleme.yml) ve
[`kurulum/derle.ps1`](kurulum/derle.ps1)):

1. Bu depo ve Arke'nin kaynak kodu indirilir. Arke **sabit bir commit'ten** alınır
   (`0b1fadc8b8a0b0a384ff869d59c36f956847e65c`); iş akışı bu commit'in Arke'nin kendi deposundaki
   `v0.14.1` etiketi olduğunu ayrıca denetler.
2. Inno Setup 6.7.4 resmî adresinden indirilir ve SHA-256 özeti denetlenir (Arke'nin kendi yayın
   iş akışındaki yöntemle aynı).
3. `arke-turkce.patch` (Türkçe metinler) ve `kurulum/kurulum-tr.patch` (kurulum programındaki
   değişiklikler) uygulanır.
4. `cargo build --release --locked --bin arke` ile derlenir. Güncelleme denetimi kapalıdır
   (`ARKE_RELEASES_REPO` boş). Bu yüzden Arke'nin **Hakkında** sayfasında sürümün yanında
   "Geliştirici derlemesi" yazar; bu, resmî kanaldan gelmeyen bir derleme olduğunu gösterir.
5. `LICENSE`, `NOTICE`, `KAYNAK.txt`, `ONCE-OKUYUN.txt` ve rehber kurulum programına eklenir;
   kurulum programı derlenir; SHA-256 özetleri yazılır.
6. Etiket gönderildiğinde (`v0.14.1-tr.N`) ayrı bir iş, derleme işinin yaptığı dosyalar için
   derleme kanıtını oluşturur ve sürümü yayımlar. Derleme işi yalnızca okuma izniyle çalışır;
   kullanılan GitHub eylemleri, Arke'nin kendi yayın iş akışındaki sürümlere sabitlenmiştir.

**Kurulum programındaki değişiklikler** (`kurulum/kurulum-tr.patch`, Arke'nin kendi kurulum
programı `installer/arke.iss` üzerine):

- Ad ve sürüm: "Arke (Türkçe, resmî olmayan derleme)"; yayımcı satırına "Türkçe derleme:
  garaceket" eklendi; destek ve güncelleme bağlantıları bu depoyu gösterir.
- Kurulum öncesi bilgi sayfası (`ONCE-OKUYUN.txt`).
- `LICENSE`, `NOTICE`, `KAYNAK.txt`, `ONCE-OKUYUN.txt` ve rehber Arke'nin klasörüne kurulur.
- Son sayfaya "Arke'yi varsayılan dosya yöneticisi yapma rehberini aç" seçeneği eklendi.
- Kurulum dosyasının adı `arke-<sürüm>-tr-setup.exe`.
- Kurulum kimliği (AppId) ve klasör resmî Arke ile aynı bırakıldı
  ([neden](#kurulum-klasörü-ve-resmî-arke-ile-birlikte-kullanma)).

## Kaynaktan kendiniz derlemek

Hazır kurulum dosyasını kullanmak istemezseniz Arke'yi bu çeviriyle kendiniz derleyebilirsiniz.
Yaklaşık **12 GB boş disk alanı** gerekir (derleme araçları yaklaşık 9 GB, derleme klasörü 2–3 GB);
derleme bu çalışmada kullanılan bilgisayarda 14 dakika sürdü.

1. Derleme araçlarını kurun (sonra PowerShell'i kapatıp yeniden açın):

   ```powershell
   winget install --id Microsoft.VisualStudio.2022.BuildTools -e --override "--passive --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
   ```

   ```powershell
   winget install --id Rustlang.Rustup -e
   ```

   ```powershell
   winget install --id Git.Git -e
   ```

2. Arke 0.14.1'i ve bu depoyu indirin:

   ```powershell
   git clone --branch v0.14.1 --depth 1 https://github.com/Koimsurai/Arke.git
   ```

   ```powershell
   git clone https://github.com/garaceket/Arke-TR-Dil-Destegi.git
   ```

3. Türkçeyi ekleyin. Betik klasörün Arke olduğunu ve Türkçenin zaten ekli olup olmadığını
   denetler, yamayı `git apply` ile uygular; Git yoksa veya yama uymazsa yalnızca Arke 0.14.1 için
   `dosyalar/` klasöründeki 14 dosyayı kopyalar:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\Arke-TR-Dil-Destegi\uygula.ps1 -ArkeYolu .\Arke
   ```

4. Derleyin; program `Arke\target\release\arke.exe` konumunda oluşur:

   ```powershell
   cd .\Arke
   ```

   ```powershell
   cargo build --release --bin arke
   ```

Kurulum programını da yapmak isterseniz [Inno Setup](https://jrsoftware.org/isinfo.php) 6.7.4 veya
üstünü kurup GitHub'daki iş akışının kullandığı betiği çalıştırın (Türkçeyi kendisi ekler,
derler ve `dist` klasörüne kurulum dosyasını yazar):

```powershell
powershell -ExecutionPolicy Bypass -File .\Arke-TR-Dil-Destegi\kurulum\derle.ps1 -ArkeYolu .\Arke -Cikti .\dist
```

## Çeviri nasıl yapıldı

**Kim, ne ile:** Bu deponun sahibi ([garaceket](https://github.com/garaceket)), Anthropic'in yapay
zekâ kodlama aracı **Claude Code**'u (model: **Claude Opus 5.5**) kendi Windows 11 bilgisayarında
kullandı. Çeviriyi, yardımcı betikleri, yamaları, kurulum ve derleme betiklerini, GitHub iş akışını
ve bu README'yi Claude yazdı; deponun sahibi isteği verdi, kararları aldı, yönlendirdi ve sonucu
kontrol etti. Çalışma Aralık 2026'da yapıldı.

**Neden bir yama, neden ayrı bir dil dosyası değil?** Arke'de sonradan yüklenebilen dil dosyası
sistemi yok. Bütün arayüz metinleri derleme sırasında `arke.exe`'nin içine paketleniyor
([rust-i18n](https://github.com/longbridge/rust-i18n) ile; Arke'nin `crates/app/build.rs` dosyası
metinleri sıkıştırıp programa gömüyor). Bu yüzden Türkçe, Arke'nin kaynak koduna eklenen satırlardan
oluşuyor ve yalnızca bu değişikliklerle derlenmiş bir Arke'de görünüyor.

1. **Arke'nin dil sistemi incelendi.** Metinler `crates/*/locales/*.yml` dosyalarında, her metin
   için her dilin bir satırı olacak şekilde tutuluyor; diller `crates/lang/src/lib.rs` içindeki
   tek bir listede tanımlı. Arke'nin kendi araçları (`cargo xtask i18n add/merge/check/report/missing`)
   yeni dil eklemeyi ve çevirileri denetlemeyi sağlıyor. Çeviri bu düzene birebir uyacak şekilde
   yapıldı. Arke'nin program mantığına hiç dokunulmadı.
2. **Çevrilecek metinler çıkarıldı.** `calisma-dosyalari/extract.py`, 10 metin dosyasındaki 2029
   anahtarı İngilizce kaynak metinleriyle birlikte okudu.
3. **Metinler gruplar hâlinde çevrildi.** Ham çeviri dosyaları `calisma-dosyalari/tr_*.txt` içinde,
   her satır `anahtar|Türkçe metin` biçiminde duruyor (`«…»` baştaki/sondaki boşlukları korur, `⏎`
   satır sonudur). Terimler Windows'un Türkçe arayüzüne uyduruldu. Çeviri sırasında yapılan birkaç
   hata (örneğin bir `%{host}` değişkeninde eksik parantez, yüzde işaretinin yanlış yorumlanma
   riski) denetimlerde yakalanıp düzeltildi.
4. **Menü kısayol harfleri seçildi.** Arke'nin testleri kısayol harflerine kurallar koyuyor: harf
   satırın kendi kelimelerinde geçmeli, aynı menüde iki satır aynı harfi paylaşmamalı.
   `calisma-dosyalari/access.py`, menüleri Arke'nin `crates/app/src/explorer/menu/access.rs`
   dosyasından alıp bu kurallara uyan harfleri seçti. Rust'ın büyük/küçük harf dönüşümü Türkçeye
   özgü olmadığı için I/İ/ı/i harfleri kısayol olarak kullanılmadı.
5. **Çeviriler dosyalara yazıldı.** `calisma-dosyalari/merge.py`, Arke'nin `cargo xtask i18n merge`
   aracının denetimlerini taklit ederek her metnin altına `tr:` satırını ekledi. Rust kurulduktan
   sonra her şey Arke'nin kendi araçlarıyla yeniden denetlendi.
6. **Diğer dosyalar güncellendi.** Toplam 14 dosya değişti:

   | Dosya | Değişiklik |
   | --- | --- |
   | `crates/lang/src/lib.rs` | Dil listesine Türkçe eklendi: kod `tr`, ad "Türkçe", Windows dili `tr` ise kendiliğinden seçilir, kısayol harfleri kelimenin içinden (`AccessKeys::InWord`), sayıdan sonra tek biçim (`Plural::Single`, "5 dosya") |
   | `crates/*/locales/*.yml` (10 dosya) | Her metnin altına `tr:` satırı (browse 391, first_run 128, menus 247, network 64, operations 336, settings 460, trash 30, workspace 243, core 102, remote 28) |
   | `installer/arke.iss` | Kurulum programına Inno Setup'ın resmî `Turkish.isl` dili ve Arke'ye özel iki kurulum mesajının Türkçesi |
   | `.typos.toml` | Yazım denetimi aracı Türkçe satırları İngilizce yazım hatası saymasın diye `tr` |
   | `crates/platform/src/locale.rs` | `tr-TR` sistem dilinin Türkçeye eşlendiğini sınayan bir test satırı |

7. **Paket hazırlandı.** Değişiklikler tek bir yama (`arke-turkce.patch`), dosyaların hazır hâlleri
   (`dosyalar/`), satır satır çeviri tablosu (`ceviri/tr.tsv`) ve kurulum betiği (`uygula.ps1`)
   olarak bu depoya kondu.
8. **Gerçek uygulamada denendi.** Rust ve Visual Studio derleme araçları kuruldu, Arke derlendi ve
   açıldı.
9. **Kurulum programı ve GitHub derlemesi hazırlandı.** Kurulum programı değişiklikleri
   (`kurulum/kurulum-tr.patch`), derleme betiği (`kurulum/derle.ps1`), GitHub iş akışı
   (`.github/workflows/derleme.yml`), bilgi sayfası ve varsayılan dosya yöneticisi rehberi
   yazıldı. Arke'nin kendi kurulum programı ve yayın iş akışı temel alındı.

## Yapılan denetimler ve sonuçları

| Denetim | Sonuç |
| --- | --- |
| `cargo xtask i18n check` (Arke'nin çeviri denetimi: aynı `%{değişkenler}`, aynı satır sonu sayısı, boş metin yok, kısayol tek harf) | Sorun yok |
| `cargo xtask i18n report` | Türkçe: 2029 çevrili, 0 eksik |
| Arke'nin menü kısayol ve metin tablosu testleri, `cargo test -p arke-app --lib -- access texts:: lang locale` | 49 test geçti, 0 başarısız |
| `cargo test -p arke-lang -p arke-platform -p arke-core -p arke-remote -p xtask` | 876 geçti, 2 başarısız (aşağıdaki nota bakın) |
| Bütün YAML dosyalarının ayrı bir YAML okuyucuyla (PyYAML) okunması | 2029 Türkçe metnin hepsi yazıldığı gibi okundu |
| Yamanın temiz bir Arke 0.14.1 kopyasına uygulanması | Paketteki 14 dosyayla birebir aynı sonuç; ikinci çalıştırmada "zaten ekli" deyip hiçbir şeye dokunmadı |
| `cargo build --bin arke` ve `cargo build --release --bin arke` | İkisi de hatasız derlendi (son kullanıcı derlemesi 14 dk 22 sn) |
| Uygulamayı açıp ekranda bakma | Pencere başlığı, kenar çubuğu, karşılama sayfası, arama kutusu, dosya listesinin sütunları ve tarihleri, durum çubuğu ve bir sağ tık menüsü Türkçe göründü |
| `kurulum/derle.ps1` ile kurulum programının yerelde yapılması (Inno Setup 6.7.4, SHA-256 denetimli) | Kurulum dosyası hatasız oluştu |
| Kurulum programını açıp ekranlarına bakma (kurmadan iptal edildi) | Kurulum biçimi ve dil seçimi Türkçe, başlık "Arke 0.14.1 (Türkçe, resmî olmayan derleme)", bilgi sayfası görünüyor, kurulum yeri `C:\Users\<ad>\AppData\Local\Programs\Arke` |

> [!NOTE]
> **Başarısız 2 test hakkında:** `arke-core` paketindeki bazı testler (`type_label_decides_between_table_windows_and_fallback`,
> `sorting_while_type_names_arrive_is_a_total_order` ve zaman zaman bir iki tane daha) `cargo test`
> ile topluca çalıştırıldığında başarısız oluyor. Aynı testler **Türkçe eklenmemiş orijinal Arke
> kodunda da aynı şekilde başarısız oluyor** ve tek başlarına çalıştırıldıklarında geçiyor. Arke
> testlerini her testi ayrı süreçte çalıştıran `cargo nextest` ile çalıştırıyor; bu testler
> muhtemelen aynı süreçte ortak durumu paylaştıkları için `cargo test` altında bozuluyor. Türkçe
> çeviriyle ilgileri yok. Bu çalışmada `cargo nextest` kullanılmadı.

## Bilinen sınırlar

- **İnsan gözden geçirmesi eksik.** Metinlerin tamamı henüz bir Türkçe konuşucusu tarafından satır
  satır okunmadı. Otomatik denetimler biçimi doğrular, anlamı ve doğallığı doğrulamaz. Garip veya
  yanlış bir ifade görürseniz lütfen [bildirin](#iletişim-ve-hata-bildirme).
- **Ekranda yalnızca bir kısmı görüldü.** Ayarlar sayfalarının, hata mesajlarının ve iletişim
  kutularının çoğu tek tek açılıp bakılmadı.
- **Kurulum yerelde baştan sona denenmedi.** Kurulum programı yerelde yapıldı ve ekranlarına
  bakıldı, ama geliştirme bilgisayarına kurulmadı; ilk tam kurulum denemesi GitHub'daki ilk
  sürümle yapılacaktır. Bu README yazıldığında GitHub iş akışı henüz çalıştırılmamıştı; aynı
  derleme betiği yerelde denendi.
- **Program imzasız.** Windows SmartScreen uyarı verebilir; [doğrulama](#indirdiğiniz-dosyayı-doğrulama)
  yollarını kullanabilirsiniz.
- **Kendini güncellemez** ve **yalnızca Arke 0.14.1 içindir.** Yeni Arke sürümleri için yamanın
  güncellenmesi ve yeniden derlenmesi gerekir.
- **Linux'ta denenmedi.** Linux'a özgü metinler de çevrildi ve testlerden geçti, ama kurulum ve
  derleme yalnızca Windows içindir.
- **Testler `cargo nextest` yerine `cargo test` ile çalıştırıldı** (yukarıdaki nota bakın).
- Karşılama sayfasında "Desktop, Downloads, Documents…" gibi İngilizce adlar görünebilir. Bunlar
  çeviri metni değil, Windows'un diskteki gerçek klasör adlarıdır.

## Çeviri kararları

- **Terimler Windows'un Türkçe arayüzüyle uyumludur:** Dosya Gezgini, Geri Dönüşüm Kutusu (Linux'ta
  Çöp Kutusu), Bu bilgisayar, Sık kullanılanlar, Giriş (Home), Özellikler, Yeniden adlandır, Ayıkla,
  Masaüstü, İndirilenler, Belgeler, Resimler.
- **Ayarlar sayfaları:** Genel, Gezinme, Sekmeler ve pencereler, Kenar çubuğu ve Giriş, Dosya
  işlemleri, Tümleştirme, Hakkında ve güncellemeler.
- **Çoğul:** Türkçede sayıdan sonra isim tekil kaldığı için ("5 dosya") dil tek biçimli çoğul
  (`Plural::Single`) olarak tanımlandı.
- **İşlem adları** isim olarak çevrildi (Kopyalama, Taşıma, Silme…). "Taşıma" gibi kelimeler emir
  gibi de okunabildiği için ilgili cümleler belirsiz kalmayacak biçimde kuruldu: "Başarısız oldu
  (%{op}): %{error}", "İptal edildi: %{op}", "Geri al: %{op}". Geri Dönüşüm Kutusu işlemi emir
  kipinde: "Geri Dönüşüm Kutusuna taşı".
- **Yüzdeler** "yüzde %{percent}" biçiminde yazıldı ("%%" işareti çeviri kütüphanesinde yanlış
  yorumlanabileceği için).
- **Tarihler** gün.ay.yıl sırasındadır: `%{day}.%{month}.%{year}`.
- **Arama sözdizimindeki tarih kelimeleri** Türkçe de yazılabilir: `dm:bugün`, `dm:dün`,
  `dm:buhafta`, `dm:buay`, `dm:buyıl` (Türkçe karaktersiz hâlleri ve İngilizceleri de çalışır).
- **Kısayol harfleri** her satırın kendi Türkçe kelimelerinden seçildi ve aynı menüde
  tekrarlanmadı; I/İ/ı/i kullanılmadı.

## Arke'nin başka bir sürümü için

Yama uymazsa çeviri Arke'nin kendi araçlarıyla yine kullanılabilir. Arke klasöründe:

1. Türkçeyi dil listesine ekleyin (`crates/lang/src/lib.rs` ve `.typos.toml` güncellenir):

   ```powershell
   cargo xtask i18n add tr --native "Türkçe" --system tr --keys in-word --plural single
   ```

2. Bu depodaki çeviriyi içeri alın:

   ```powershell
   cargo xtask i18n merge tr ..\Arke-TR-Dil-Destegi\ceviri\tr.tsv
   ```

   Yeni sürümde kaldırılmış bir anahtar varsa araç hiçbir şey yazmadan hangileri olduğunu söyler;
   o satırları `tr.tsv` dosyasından silip komutu yeniden çalıştırın.

3. Hâlâ çevrilmemiş metinleri görün:

   ```powershell
   cargo xtask i18n missing tr
   ```

Bu yolla kurulum programının Türkçesi ve `locale.rs` test satırı eklenmez; onları
`arke-turkce.patch` dosyasından elle alabilirsiniz.

## Depodaki dosyalar

| Dosya / klasör | İçerik |
| --- | --- |
| `arke-turkce.patch` | Türkçe dil desteği: 14 dosyadaki bütün değişiklikler, tek bir yama |
| `dosyalar/` | Değiştirilmiş 14 dosyanın Arke 0.14.1'e göre hazır hâlleri, Arke'deki yollarıyla |
| `ceviri/tr.tsv` | Çevirinin kendisi: anahtar, Türkçe metin ve İngilizce kaynak, satır satır (`cargo xtask i18n merge` ile kullanılabilir) |
| `uygula.ps1` | Türkçeyi bir Arke kaynak klasörüne ekleyen PowerShell betiği |
| `kurulum/derle.ps1` | Türkçe Arke'yi ve kurulum programını yapan betik (GitHub iş akışı bunu çalıştırır) |
| `kurulum/kurulum-tr.patch` | Arke'nin kurulum programındaki değişiklikler |
| `kurulum/ONCE-OKUYUN.txt` | Kurulumun başında gösterilen ve Arke'nin klasörüne kurulan bilgi metni |
| `kurulum/Varsayilan-dosya-yoneticisi.html` | Arke'yi varsayılan dosya yöneticisi yapma rehberi (kurulumla gelir) |
| `kurulum/surum-notlari.md` | GitHub sürüm sayfasının metni için şablon |
| `.github/workflows/derleme.yml` | GitHub Actions derleme ve yayımlama iş akışı |
| `calisma-dosyalari/` | Çeviride kullanılan yardımcı betikler (`extract.py`, `access.py`, `merge.py`) ve ham çeviri dosyaları (`tr_*.txt`); şeffaflık için olduğu gibi kondu |
| `LICENSE` | Arke'nin lisansı (GNU AGPL-3.0) |
| `NOTICE` | Arke'nin telif ve lisans bildirimi |

`calisma-dosyalari/` içindeki betikler tek seferlik kullanım için yazıldı ve Python 3 ister. Örneğin
`python calisma-dosyalari/merge.py <Arke klasörü> calisma-dosyalari` komutu, ham çeviri dosyalarını
Arke'nin metin dosyalarıyla karşılaştırıp sorunları listeler; `--write` eklenirse dosyalara yazar.

<a id="iletişim-ve-hata-bildirme"></a>

## İletişim ve hata bildirme

- **Çeviri hataları ve düzeltme önerileri:** **bilgi@gerekendijital.com** adresine yazabilir ya da
  bu deponun [Issues](https://github.com/garaceket/Arke-TR-Dil-Destegi/issues) bölümünü
  kullanabilirsiniz. Nerede gördüğünüzü, şu anki metni ve önerinizi eklerseniz düzeltmek kolaylaşır.
- **GitHub:** [github.com/garaceket](https://github.com/garaceket)
- **Arke'nin kendi hataları:** [Arke'nin Issues sayfasına](https://github.com/Koimsurai/Arke/issues)
  bildirin, ama önce sorunun resmî Arke'de de olduğundan emin olun; Türkçe derlemeye özgü
  sorunları lütfen Arke'nin geliştiricisine değil bize bildirin.
- **Resmî Türkçe:** Arke'nin geliştiricisi yeni dilleri kendisi çeviriyor ve o dili isteyenlerden
  deneme sürümünü okumalarını istiyor. Türkçe isteyen bir issue varsa 👍 verin, yoksa açabilirsiniz.

## Lisans ve atıf

- **Arke** © 2026 Koimsurai, [GNU Affero General Public License 3.0](LICENSE) (yalnızca 3.0) ile
  lisanslı özgür bir yazılımdır. Kaynak kodu: <https://github.com/Koimsurai/Arke>.
- Bu depodaki çeviri, değişiklikler ve derlemeler de **aynı lisansla (AGPL-3.0-only)** dağıtılır.
- Lisansın 5. bölümü ve Arke'nin [NOTICE](NOTICE) dosyası gereği: `dosyalar/` klasöründeki
  dosyalar, iki yama ve sürümlerdeki program, Arke 0.14.1'in **değiştirilmiş** hâlleridir.
  Değişiklikler 20 Aralık 2026'da yapıldı ve bu README'de tek tek listelendi. Her kurulumla gelen
  `KAYNAK.txt`, o kopyanın tam olarak hangi koddan derlendiğini yazar.
- "Arke" adı ve logosu Arke'nin geliştiricisine aittir. Bu proje bu adı yalnızca hangi programın
  çevirisi olduğunu belirtmek için kullanır.
