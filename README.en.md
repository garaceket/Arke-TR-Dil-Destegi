# Turkish Language Support for Arke

[Türkçe](README.md) · **English**

An **unofficial** Turkish translation of the [Arke](https://github.com/Koimsurai/Arke) file
manager, and an easy-to-install Arke built with it. **All 2,029 texts** in Arke's interface are
translated: menus, Settings, file operations, error messages, preview, search, network connections
(SMB, SFTP, WebDAV, FTP), archives, the Recycle Bin, the welcome page and updates.

> [!IMPORTANT]
> - This project is **not part of Arke**. It has no connection to Arke's developer (Koimsurai)
>   and is not endorsed by them.
> - The translation was **made with AI** (Anthropic's Claude model, through Claude Code). It
>   passed automated checks and was partly checked on screen, but no person has yet read every
>   text line by line ([Known limitations](#known-limitations)).
> - It is made for the **Arke 0.14.1** source code.
> - It is non-profit. Work on this project stops when Arke gets official Turkish.

## Contents

- [Download and install](#download-and-install)
- [Making Arke the default file manager](#making-arke-the-default-file-manager)
- [Install folder, and using it alongside official Arke](#install-folder-and-using-it-alongside-official-arke)
- [Why this project exists](#why-this-project-exists)
- [Verifying your download](#verifying-your-download)
- [How the installer is built](#how-the-installer-is-built)
- [Building it yourself](#building-it-yourself)
- [How the translation was made](#how-the-translation-was-made)
- [Checks and results](#checks-and-results)
- [Known limitations](#known-limitations)
- [Translation choices](#translation-choices)
- [For another Arke version](#for-another-arke-version)
- [Files in this repository](#files-in-this-repository)
- [Contact and reporting problems](#contact-and-reporting-problems)
- [License and attribution](#license-and-attribution)

## Download and install

You don't need any build tools.

1. Download **`arke-0.14.1-tr-setup.exe`** from the
   [**Releases**](https://github.com/garaceket/Arke-TR-Dil-Destegi/releases/latest) page.
2. Run it. The program is unsigned, so Windows SmartScreen may warn: click the more-info link,
   then **Run anyway**. You can [verify the file](#verifying-your-download) first.
3. On the first screen, choose how to install:
   - **For the current user only** (recommended, no administrator approval):
     `C:\Users\<you>\AppData\Local\Programs\Arke`
   - **For all users** (asks for administrator approval): `C:\Program Files\Arke`
4. Setup first shows an information page about what this build is, then asks where to install.
   We recommend keeping the suggested folder.
5. The last page offers to start Arke and to **open the guide to making Arke the default file
   manager**.

If Windows is set to Turkish, Arke opens in Turkish by itself. Otherwise choose **Türkçe** in
**Settings › General › Language**.

**To uninstall:** Windows Settings › Apps › **Arke (Türkçe, resmî olmayan derleme)** › Uninstall.
The uninstaller asks whether to keep your settings.

Setup also puts these in Arke's folder: `LICENSE`, `NOTICE` (Arke's copyright notice),
`KAYNAK.txt` (exactly what this copy was built from), `ONCE-OKUYUN.txt` and
`Varsayilan-dosya-yoneticisi.html` (the guide).

## Making Arke the default file manager

Arke has a setting for this; nothing else in Windows needs changing, and you can undo it any time.
The same guide can be opened from the last page of setup. In this build the settings are shown in
Turkish; the English names are in brackets.

**Turning it on:**

1. Open Arke and click **Ayarlar** (Settings) at the bottom left.
2. Choose the **Tümleştirme** (Integration) page.
3. In the **Windows** group, turn on **Klasörleri Arke'de aç** (Open folders in Arke). Folders
   other programs open, "Show in folder" included, now open in Arke.
4. Optionally also turn on **Win+E ve Dosya Gezgini simgesi de Arke'yi açar** (Win+E and the File
   Explorer icon open Arke too). It needs **Pencereler kapatıldıktan sonra çalışmaya devam et**
   (Keep running after closing windows) under **Genel** (General), which is on by default.
5. Taskbar: right-click File Explorer and unpin it; with Arke open, right-click its taskbar icon
   and pin it.

Programs running as administrator (such as Task Manager) still open File Explorer. When needed,
Arke shows a **Düzelt** (Fix) button for that in the same place; it asks for administrator approval
once.

**Undoing it:**

- Turn the same switch off. Arke puts Windows' previous settings back exactly.
- Uninstalling Arke from Windows Settings › Apps undoes it too.
- If Arke doesn't start and folders don't open, this hands folders back to File Explorer (for an
  all-users install the path is `C:\Program Files\Arke\arke.exe`):

  ```powershell
  & "$env:LOCALAPPDATA\Programs\Arke\arke.exe" --restore-explorer
  ```

## Install folder, and using it alongside official Arke

> [!WARNING]
> **Don't move, rename or delete Arke's folder by hand.**
> With "Open folders in Arke" on, Windows stores Arke's full path (for example
> `C:\Users\<you>\AppData\Local\Programs\Arke\arke.exe`). If the program isn't there, folders
> opened from other programs may not open. That is why setup puts Arke in a permanent folder. To
> remove Arke, use Windows Settings › Apps: the uninstaller undoes that setting first. If Arke was
> moved somehow, starting it once from its new place repairs the record.

**Conflicts with official Arke:**

- This installer uses **the same install identity and folder** as official Arke. If official Arke
  is installed, this build **takes its place**; the two are never installed at once. Your
  settings, pinned folders and workspaces are kept.
- We chose this on purpose: two separate installs would share one settings folder, and removing one
  could break the other's settings and its "Open folders in Arke".
- **To go back to official Arke**, run the official installer; it takes this build's place in the
  same way. When Arke gets official Turkish, that's all you need to do.
- If a **newer** official Arke is installed, this installer takes it back to 0.14.1. In that case
  we suggest staying on the official version until a Turkish build of the new version is out.
- This build **does not update itself** (it is built with the update check off). New Turkish
  builds are published on the [Releases](https://github.com/garaceket/Arke-TR-Dil-Destegi/releases)
  page.
- If you also run official Arke's portable exe and turn on "Open folders in Arke" there too,
  folders open in **whichever copy turned it on last**.

## Why this project exists

We love Arke: it is a fast, carefully made file manager that is a pleasure to use. But it has no
Turkish. We made this so that anyone who wants to use Arke in Turkish can.

- **It is non-profit.** It earns nothing; no donations or fees are asked.
- **It is temporary.** When Arke gets official Turkish, work on this project stops and users are
  pointed to the official version.
- **We congratulate Arke's developer and appreciate their work.** All the work and rights in Arke
  belong to Koimsurai; this project's share is only the translation and the build.
- **We don't want to do anything unlawful; our only aim is to help users.** Arke is published
  under the GNU AGPL-3.0, which allows changing and sharing the code. We follow its terms: the
  source is open, the license and copyright notice are next to the program, what was changed and
  what it was built from are written down, and the name "Arke" is used only to say which program
  this translates.
- Arke's developer currently does not accept outside code or translations
  ([CONTRIBUTING.md](https://github.com/Koimsurai/Arke/blob/main/CONTRIBUTING.md)), so the
  translation stands as a separate project. If the developer has any request or objection about
  this project, we ask them to [contact us](#contact-and-reporting-problems); we will act on it
  right away.

## Verifying your download

The program is unsigned, so there are two ways to check that your download really came from this
repository.

**1. SHA-256 hash (fingerprint).** Each release has a `SHA256SUMS.txt` file and a table in its
notes. In PowerShell:

```powershell
Get-FileHash .\arke-0.14.1-tr-setup.exe
```

The value must match the release page. After installing, you can check `arke.exe` in Arke's folder
the same way; its value is in `KAYNAK.txt` and `SHA256SUMS.txt`.

**2. Build provenance.** GitHub keeps an attestation for each release's exes. With the
[GitHub CLI](https://cli.github.com):

```powershell
gh attestation verify .\arke-0.14.1-tr-setup.exe -R garaceket/Arke-TR-Dil-Destegi
```

```powershell
gh attestation verify "$env:LOCALAPPDATA\Programs\Arke\arke.exe" -R garaceket/Arke-TR-Dil-Destegi
```

This proves the file was built by this repository's [build workflow](.github/workflows/derleme.yml),
on GitHub's server, from a specific commit. It doesn't prove what the code does; for that, the code
itself is open: Arke's source and the two patches in this repository.

## How the installer is built

The installer in the releases is not built on anyone's own computer but with **GitHub Actions**, on
GitHub's Windows server, in steps anyone can see. Every run's full log stays in the repository's
[Actions](https://github.com/garaceket/Arke-TR-Dil-Destegi/actions) tab. The steps
([`.github/workflows/derleme.yml`](.github/workflows/derleme.yml) and
[`kurulum/derle.ps1`](kurulum/derle.ps1)):

1. This repository and Arke's source are downloaded. Arke is taken **from a fixed commit**
   (`0b1fadc8b8a0b0a384ff869d59c36f956847e65c`); the workflow also checks that this commit is the
   `v0.14.1` tag in Arke's own repository.
2. Inno Setup 6.7.4 is downloaded from its official address and its SHA-256 checked (the same
   method as Arke's own release workflow).
3. `arke-turkce.patch` (Turkish texts) and `kurulum/kurulum-tr.patch` (installer changes) are
   applied.
4. It is built with `cargo build --release --locked --bin arke`, with the update check off
   (`ARKE_RELEASES_REPO` empty). That is why Arke's **About** page says "Geliştirici derlemesi"
   (Dev build) next to the version: it was not built through the official channel.
5. `LICENSE`, `NOTICE`, `KAYNAK.txt`, `ONCE-OKUYUN.txt` and the guide are added to the installer;
   the installer is built; SHA-256 hashes are written.
6. When a tag is pushed (`v0.14.1-tr.N`), a separate job creates the build provenance for the
   files the build job made and publishes the release. The build job runs with read-only
   permissions; the GitHub actions used are pinned to the versions in Arke's own release workflow.

**Changes to the installer** (`kurulum/kurulum-tr.patch`, on top of Arke's own installer
`installer/arke.iss`):

- Name and version: "Arke (Türkçe, resmî olmayan derleme)" (unofficial Turkish build); "Türkçe
  derleme: garaceket" added to the publisher; support and update links point to this repository.
- An information page before installing (`ONCE-OKUYUN.txt`).
- `LICENSE`, `NOTICE`, `KAYNAK.txt`, `ONCE-OKUYUN.txt` and the guide are installed in Arke's folder.
- The last page offers to open the default file manager guide.
- The installer file is named `arke-<version>-tr-setup.exe`.
- The install identity (AppId) and folder stay the same as official Arke
  ([why](#install-folder-and-using-it-alongside-official-arke)).

## Building it yourself

If you'd rather not use the ready-made installer, you can build Arke with this translation
yourself. You need about **12 GB of free disk space** (the build tools take about 9 GB and the
build folder 2–3 GB); the build took 14 minutes on the computer used for this work.

1. Install the build tools (then close and reopen PowerShell):

   ```powershell
   winget install --id Microsoft.VisualStudio.2022.BuildTools -e --override "--passive --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
   ```

   ```powershell
   winget install --id Rustlang.Rustup -e
   ```

   ```powershell
   winget install --id Git.Git -e
   ```

2. Download Arke 0.14.1 and this repository:

   ```powershell
   git clone --branch v0.14.1 --depth 1 https://github.com/Koimsurai/Arke.git
   ```

   ```powershell
   git clone https://github.com/garaceket/Arke-TR-Dil-Destegi.git
   ```

3. Add Turkish. The script (its messages are in Turkish) checks that the folder is Arke and whether
   Turkish is already there, applies the patch with `git apply`, and without Git or if the patch
   doesn't fit copies the 14 files from `dosyalar/`, for Arke 0.14.1 only:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\Arke-TR-Dil-Destegi\uygula.ps1 -ArkeYolu .\Arke
   ```

4. Build; the program is then at `Arke\target\release\arke.exe`:

   ```powershell
   cd .\Arke
   ```

   ```powershell
   cargo build --release --bin arke
   ```

To make the installer too, install [Inno Setup](https://jrsoftware.org/isinfo.php) 6.7.4 or later
and run the same script the GitHub workflow uses (it adds Turkish itself, builds, and writes the
installer to `dist`):

```powershell
powershell -ExecutionPolicy Bypass -File .\Arke-TR-Dil-Destegi\kurulum\derle.ps1 -ArkeYolu .\Arke -Cikti .\dist
```

## How the translation was made

**Who, with what:** The owner of this repository ([garaceket](https://github.com/garaceket)) used
Anthropic's AI coding tool **Claude Code** (model: **Claude Opus 5.5**) on their own Windows 11
computer. Claude wrote the translation, the helper scripts, the patches, the install and build
scripts, the GitHub workflow and this README; the owner made the request and the decisions,
steered the work and checked the result. The work was done in December 2026.

**Why a patch and not a separate language file?** Arke has no language files you can add later.
All interface texts are packed into `arke.exe` when it is built (with
[rust-i18n](https://github.com/longbridge/rust-i18n); Arke's `crates/app/build.rs` compresses the
texts into the program). So the Turkish translation is a set of lines added to Arke's source code,
and it only shows in an Arke built with those changes.

1. **Arke's language system was studied.** Arke keeps its texts in `crates/*/locales/*.yml`, one
   line per language under each text; the languages are defined in one list in
   `crates/lang/src/lib.rs`. Arke's own tools (`cargo xtask i18n add/merge/check/report/missing`)
   add a language and check translations. The translation follows that layout exactly. Arke's
   program logic was not touched.
2. **The texts to translate were extracted.** `calisma-dosyalari/extract.py` read the 2,029 keys in
   the 10 text files with their English source texts.
3. **The texts were translated in groups.** The raw translation files are in
   `calisma-dosyalari/tr_*.txt`, one `key|Turkish text` per line (`«…»` keeps leading/trailing
   spaces, `⏎` is a line break). Terms follow the Turkish Windows interface. A few mistakes made
   while translating (for example a missing brace in a `%{host}` variable, and a percent sign the
   library might misread) were caught by the checks and fixed.
4. **Menu access keys were chosen.** Arke's tests set rules for access keys: the letter must be in
   the row's own words, and no two rows of a menu may share a letter. `calisma-dosyalari/access.py`
   took the menus from Arke's `crates/app/src/explorer/menu/access.rs` and picked letters that
   follow these rules. Rust's case conversion is not Turkish-aware, so I/İ/ı/i are not used as
   access keys.
5. **The translations were written into the files.** `calisma-dosyalari/merge.py` added a `tr:`
   line under each text, repeating the checks of Arke's `cargo xtask i18n merge`. After Rust was
   installed, everything was checked again with Arke's own tools.
6. **The other files were updated.** 14 files changed in total:

   | File | Change |
   | --- | --- |
   | `crates/lang/src/lib.rs` | Turkish added to the language list: code `tr`, name "Türkçe", chosen by itself when Windows is set to `tr`, access keys inside the word (`AccessKeys::InWord`), one form after numbers (`Plural::Single`, "5 dosya") |
   | `crates/*/locales/*.yml` (10 files) | A `tr:` line under every text (browse 391, first_run 128, menus 247, network 64, operations 336, settings 460, trash 30, workspace 243, core 102, remote 28) |
   | `installer/arke.iss` | Inno Setup's official `Turkish.isl` language in the installer, plus Turkish for Arke's two own installer messages |
   | `.typos.toml` | `tr` added so the spell checker doesn't treat Turkish lines as English typos |
   | `crates/platform/src/locale.rs` | A test line checking that the `tr-TR` system language maps to Turkish |

7. **The package was put together.** The changes went into this repository as one patch
   (`arke-turkce.patch`), the changed files themselves (`dosyalar/`), a line-by-line translation
   table (`ceviri/tr.tsv`) and an install script (`uygula.ps1`).
8. **It was tried in the real app.** Rust and the Visual Studio build tools were installed, Arke was
   built and opened.
9. **The installer and the GitHub build were prepared.** The installer changes
   (`kurulum/kurulum-tr.patch`), the build script (`kurulum/derle.ps1`), the GitHub workflow
   (`.github/workflows/derleme.yml`), the information page and the default file manager guide were
   written, based on Arke's own installer and release workflow.

## Checks and results

| Check | Result |
| --- | --- |
| `cargo xtask i18n check` (Arke's translation check: same `%{variables}`, same number of line breaks, no empty texts, one-letter access keys) | No problems |
| `cargo xtask i18n report` | Turkish: 2,029 translated, 0 missing |
| Arke's access key and text table tests, `cargo test -p arke-app --lib -- access texts:: lang locale` | 49 passed, 0 failed |
| `cargo test -p arke-lang -p arke-platform -p arke-core -p arke-remote -p xtask` | 876 passed, 2 failed (see the note below) |
| Reading all YAML files with a separate YAML parser (PyYAML) | All 2,029 Turkish texts read back exactly as written |
| Applying the patch to a clean copy of Arke 0.14.1 | Exactly the same 14 files as in this package; a second run said "already added" and changed nothing |
| `cargo build --bin arke` and `cargo build --release --bin arke` | Both built without errors (release build 14 min 22 s) |
| Opening the app and looking at it | Window title, sidebar, welcome page, search box, file list columns and dates, status bar and a context menu showed in Turkish |
| Making the installer locally with `kurulum/derle.ps1` (Inno Setup 6.7.4, SHA-256 checked) | Installer built without errors |
| Opening the installer and looking at its screens (cancelled without installing) | Install mode and language dialogs in Turkish, title "Arke 0.14.1 (Türkçe, resmî olmayan derleme)", information page shown, install folder `C:\Users\<name>\AppData\Local\Programs\Arke` |

> [!NOTE]
> **About the 2 failing tests:** some tests in the `arke-core` package
> (`type_label_decides_between_table_windows_and_fallback`,
> `sorting_while_type_names_arrive_is_a_total_order`, and now and then one or two others) fail
> when run together with `cargo test`. The same tests **fail the same way on the original Arke code
> without Turkish**, and pass when run on their own. Arke runs its tests with `cargo nextest`,
> which runs each test in its own process; these tests most likely share state within one process
> and break under `cargo test`. They have nothing to do with the translation. `cargo nextest` was
> not used in this work.

## Known limitations

- **Human review is incomplete.** No Turkish speaker has yet read every text line by line. The
  automated checks verify form, not meaning or naturalness. If you see an odd or wrong phrase,
  please [report it](#contact-and-reporting-problems).
- **Only part of it was looked at on screen.** Most Settings pages, error messages and dialogs
  were not opened one by one.
- **A full install was not tried locally.** The installer was built locally and its screens were
  checked, but it was not installed on the development computer; the first full install test is
  the first release on GitHub. When this README was written the GitHub workflow had not run yet;
  the same build script was tried locally.
- **The program is unsigned.** Windows SmartScreen may warn; you can use the
  [verification](#verifying-your-download) steps.
- **It doesn't update itself** and **is for Arke 0.14.1 only.** New Arke versions need the patch
  updated and a new build.
- **Not tried on Linux.** The Linux-only texts are translated and pass the tests, but the installer
  and build are for Windows only.
- **Tests were run with `cargo test`, not `cargo nextest`** (see the note above).
- The welcome page may show English names like "Desktop, Downloads, Documents…". These are not
  translated texts but the real folder names on disk.

## Translation choices

- **Terms follow the Turkish Windows interface:** Dosya Gezgini (File Explorer), Geri Dönüşüm
  Kutusu (Recycle Bin; Çöp Kutusu on Linux), Bu bilgisayar (This PC), Sık kullanılanlar
  (Favorites), Giriş (Home), Özellikler (Properties), Yeniden adlandır (Rename), Ayıkla (Extract),
  Masaüstü, İndirilenler, Belgeler, Resimler.
- **Settings pages:** Genel, Gezinme, Sekmeler ve pencereler, Kenar çubuğu ve Giriş, Dosya
  işlemleri, Tümleştirme, Hakkında ve güncellemeler.
- **Plurals:** in Turkish a noun stays singular after a number ("5 dosya"), so the language uses a
  single form (`Plural::Single`).
- **Operation names** are nouns (Kopyalama, Taşıma, Silme…). Words like "Taşıma" can also read as a
  command, so the sentences using them are built to avoid that: "Başarısız oldu (%{op}): %{error}",
  "İptal edildi: %{op}", "Geri al: %{op}". The Recycle Bin operation is an imperative: "Geri Dönüşüm
  Kutusuna taşı".
- **Percentages** are written "yüzde %{percent}" (a "%%" sign could be misread by the translation
  library).
- **Dates** are day.month.year: `%{day}.%{month}.%{year}`.
- **Date words in the search syntax** also work in Turkish: `dm:bugün`, `dm:dün`, `dm:buhafta`,
  `dm:buay`, `dm:buyıl` (also without Turkish letters, and the English words still work).
- **Access keys** come from each row's own Turkish words and don't repeat within a menu; I/İ/ı/i
  are not used.

## For another Arke version

If the patch doesn't fit, the translation can still be used with Arke's own tools. In the Arke
folder:

1. Add Turkish to the language list (updates `crates/lang/src/lib.rs` and `.typos.toml`):

   ```powershell
   cargo xtask i18n add tr --native "Türkçe" --system tr --keys in-word --plural single
   ```

2. Bring in the translation from this repository:

   ```powershell
   cargo xtask i18n merge tr ..\Arke-TR-Dil-Destegi\ceviri\tr.tsv
   ```

   If the new version has removed a key, the tool writes nothing and lists which ones; delete those
   lines from `tr.tsv` and run the command again.

3. See the texts still untranslated:

   ```powershell
   cargo xtask i18n missing tr
   ```

This way does not add the installer's Turkish or the `locale.rs` test line; you can take those from
`arke-turkce.patch` by hand.

## Files in this repository

| File / folder | Contents |
| --- | --- |
| `arke-turkce.patch` | Turkish language support: all changes to the 14 files as one patch |
| `dosyalar/` | The 14 changed files, ready for Arke 0.14.1, at their paths in Arke |
| `ceviri/tr.tsv` | The translation itself: key, Turkish text and English source, line by line (usable with `cargo xtask i18n merge`) |
| `uygula.ps1` | PowerShell script that adds Turkish to an Arke source folder |
| `kurulum/derle.ps1` | Script that builds Turkish Arke and its installer (the GitHub workflow runs it) |
| `kurulum/kurulum-tr.patch` | The changes to Arke's installer |
| `kurulum/ONCE-OKUYUN.txt` | Information text shown at the start of setup and installed in Arke's folder |
| `kurulum/Varsayilan-dosya-yoneticisi.html` | Guide to making Arke the default file manager (installed with it) |
| `kurulum/surum-notlari.md` | Template for the GitHub release page text |
| `.github/workflows/derleme.yml` | GitHub Actions build and publish workflow |
| `calisma-dosyalari/` | The helper scripts used while translating (`extract.py`, `access.py`, `merge.py`) and the raw translation files (`tr_*.txt`), included as they were for transparency |
| `LICENSE` | Arke's license (GNU AGPL-3.0) |
| `NOTICE` | Arke's copyright and license notice |

The scripts in `calisma-dosyalari/` were written for one-time use and need Python 3. For example,
`python calisma-dosyalari/merge.py <Arke folder> calisma-dosyalari` compares the raw translation
files with Arke's text files and lists problems; with `--write` it writes them.

## Contact and reporting problems

- **Translation mistakes and suggestions:** write to **bilgi@gerekendijital.com** or use this
  repository's [Issues](https://github.com/garaceket/Arke-TR-Dil-Destegi/issues). Saying where you
  saw it, what it says now and what you suggest makes it easy to fix.
- **GitHub:** [github.com/garaceket](https://github.com/garaceket)
- **Problems in Arke itself:** report them on [Arke's issues page](https://github.com/Koimsurai/Arke/issues),
  but first make sure the problem is in official Arke too; please report problems specific to
  the Turkish build to us, not to Arke's developer.
- **Official Turkish:** Arke's developer translates new languages themselves and asks the people
  who requested a language to read it in a release candidate. If there is an issue asking for
  Turkish, give it a 👍; if not, you can open one.

## License and attribution

- **Arke** © 2026 Koimsurai is free software under the
  [GNU Affero General Public License 3.0](LICENSE) (version 3 only). Source code:
  <https://github.com/Koimsurai/Arke>.
- The translation, changes and builds in this repository are distributed under **the same license
  (AGPL-3.0-only)**.
- As section 5 of the license and Arke's [NOTICE](NOTICE) file ask: the files in `dosyalar/`, the
  two patches and the program in the releases are **modified** versions of Arke 0.14.1. The
  changes were made on 20 December 2026 and are listed one by one in this README. The
  `KAYNAK.txt` installed with each copy says exactly what that copy was built from.
- The name and logo "Arke" belong to Arke's developer. This project uses the name only to say
  which program it translates.
