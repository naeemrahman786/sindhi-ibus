# Sindhi Keyboards for IBus (Linux): M.B. Sindhi and SLA Sindhi

Type Sindhi on Linux with the **M.B. Sindhi** or the **SLA Sindhi** keyboard layout. SLA is the layout of the Sindhi Language Authority.

This keyboard works as an **IBus input method**. It is made for people who want the same typing as the Windows "MB Sindhi SK 2.0" keyboard, including the keys that type **two Unicode characters with one key press**.

![The M.B. Sindhi keyboard layout. Keys that type two characters are orange.](images/keyboard-mb-sindhi.png)

![The SLA Sindhi keyboard layout. Keys that type two characters are orange.](images/keyboard-sla-sindhi.png)

*These pictures are made from the layout files `sd-mb-sindhi.mim` and `sd-sla-sindhi.mim`.*

## Now part of m17n-db

Both keyboards are now part of **[m17n-db](https://savannah.nongnu.org/projects/m17n)**, the input method database used by Linux distributions. They were added in **m17n-db 1.8.20** (December 2026).

- Pull request: https://github.com/mike-fabian/m17n-db/pull/30
- Input method names: `sd-mb-sindhi` and `sd-sla-sindhi`

This means that, once your Linux distribution ships m17n-db 1.8.20 or newer, you will find **M.B. Sindhi** and **SLA Sindhi** in IBus and Fcitx 5 **without installing anything from this repo**.

If your distribution still has an older m17n-db, use the install steps below. You can check your version with:

```bash
apt policy m17n-db      # Ubuntu / Debian
```

## Interactive guide

Open `docs/index.html` in your web browser. It works offline, with no install.

- **Layouts:** two buttons at the top switch between M.B. Sindhi and SLA Sindhi.
- **Keyboard:** press keys on your own keyboard, or click the keys on the screen. Hold `Shift` or `Right Alt` to see the other levels. Your typing appears in a box, and you can copy it.
- **Two-character keys:** click a button to type the characters and see their Unicode codes.
- **How it works:** pick a key and press Play to see the steps.

To share it as a web page, turn on **GitHub Pages** for this repo (Settings → Pages → Branch `main`, folder `/docs`). GitHub does not run interactive pages inside the README, so the README shows pictures and the web page is the interactive version.

## Why IBus and not a normal Linux keyboard layout?

A normal Linux keyboard layout (XKB) can type only **one character** with one key.
Some MB Sindhi keys need **two characters**, for example `Shift+3` types `ء` and `ِ` together.

IBus can type more than one character with one key. So this project uses IBus, and it works in LibreOffice, Brave and the GNOME text editor.

![One key press goes through IBus and the app gets two characters](images/how-it-works.png)

## What you get

- All keys: normal, `Shift` and `Right Alt` (AltGr). AltGr works both when Right Alt is set as AltGr (ISO_Level3_Shift) and when it acts as a normal Alt key.
- Works with **IBus** (tested) and **Fcitx 5** (through fcitx5-m17n).
- Keys that type two characters with one key press.
- A short name and symbol in the input menu: **M.B. Sindhi** and **SLA Sindhi**, both with the symbol `snd`.
- One script to install, update and remove everything.

## Tested on

- Ubuntu 26.04
- GNOME with Wayland (and XWayland apps)
- LibreOffice, Brave and GNOME Text Editor

## What you need

- A Linux system with IBus (Ubuntu with GNOME already has it).
- The `ibus-m17n` package. The install script installs it for you.

## Quick install

1. Download this repo. Click **Code → Download ZIP**, or use `git clone`.
2. Open a terminal in the repo folder and run:

   ```bash
   bash sindhi-ibus.sh install
   ```

3. Open **Settings → Keyboard → Input Sources → +**.
4. Choose **Sindhi → M.B. Sindhi** or **Sindhi → SLA Sindhi** (you can add both) and click **Add**.
5. Press `Super + Space` to switch to the new keyboard.


If you do not see the keyboards in the list, log out and log in once, then try again.


## Manual install (without the script)

1. Install the packages:

   ```bash
   sudo apt install ibus ibus-m17n m17n-db
   ```

2. Copy the keyboard file:

   ```bash
   mkdir -p ~/.m17n.d
   cp sd-*.mim ~/.m17n.d/
   ```

3. Restart IBus:

   ```bash
   ibus restart
   ```

4. Add the keyboard in **Settings → Keyboard → Input Sources**, as in step 3 and 4 above.

With the manual install, the menu name will look like `sd-mb-sindhi (m17n)`. The script gives it a nicer name. See the next part.

## Nice name and symbol (optional)

By default IBus shows the name `sd-mb-sindhi (m17n)` and a Devanagari symbol. The script changes this to **M.B. Sindhi** and **SLA Sindhi**, both with the symbol `snd`. It adds a small entry to this system file:

```
/usr/share/ibus-m17n/default.xml
```

The script makes a backup first: `default.xml.bak`.

To change a name or a symbol, open `sindhi-ibus.sh` and edit the `LAYOUTS` list at the top (name, menu name, symbol), then run the `install` command again:

```bash
LAYOUTS=(
  "mb-sindhi|M.B. Sindhi|snd"
  "sla-sindhi|SLA Sindhi|snd"
)
```

## Keys that type two characters

The interactive guide shows these too. Click a key there to type it.

### M.B. Sindhi

| Key | Result | Unicode |
|---|---|---|
| `Shift+3` | ءِ | U+0621 U+0650 |
| `Shift+4` | ءَ | U+0621 U+064E |
| `Shift+5` | ءُ | U+0621 U+064F |
| `Shift+6` | ءٌ | U+0621 U+064C |
| `Shift+G` | گه | U+06AF U+0647 |
| `Shift+J` | جه | U+062C U+0647 |
| `Right Alt+J` | RLM mark and `@` | U+200F U+0040 |

### SLA Sindhi

| Key | Result | Unicode |
|---|---|---|
| `Shift+3` | ءِ | U+0621 U+0650 |
| `Shift+4` | ءَ | U+0621 U+064E |
| `Shift+5` | ءُ | U+0621 U+064F |
| `Shift+6` | ءٌ | U+0621 U+064C |
| `Right Alt+R` | ڙه | U+0699 U+0647 |
| `Shift+G` | گه | U+06AF U+0647 |
| `Shift+J` | جه | U+062C U+0647 |
| `Right Alt+J` | RLM mark and `@` | U+200F U+0040 |
| `Shift+L` | له | U+0644 U+0647 |
| `Right Alt+L` | ڻه | U+06BB U+0647 |
| `Right Alt+N` | نه | U+0646 U+0647 |
| `Right Alt+M` | مه | U+0645 U+0647 |

## How to type

- Keys are read by their **US keyboard position**. Press the key where it is on a US keyboard.
- `Shift` gives the second level.
- `Right Alt` gives the third level, for example `Right Alt+Q` types the zabar tanween `ً`.
- Numbers and many symbols work like a normal keyboard.

## After an update

An update of the `ibus-m17n` package can bring back the old name and symbol. Run the install command again. It is safe to run it many times.

```bash
bash sindhi-ibus.sh install
```

## Check what is installed

```bash
bash sindhi-ibus.sh status
```

## Remove everything

```bash
bash sindhi-ibus.sh uninstall
```

Then remove **M.B. Sindhi** from **Settings → Keyboard → Input Sources**.

## Problems and fixes

**I cannot find M.B. Sindhi in the list.**
Run `ibus restart`. If it is still missing, log out and log in again. Make sure the file is at `~/.m17n.d/sd-mb-sindhi.mim`.

**The name or symbol did not change.**
Remove the keyboard from Input Sources and add it again.

**A key types the wrong character.**
Make sure you copied the latest `sd-mb-sindhi.mim` into `~/.m17n.d/`, then run `ibus restart`.

**Right Alt does not work.**
Open **Settings → Keyboard → Alternate Characters Key** and set it to the default value, then try again.

**I cannot type English letters.**
This keyboard types Sindhi on every letter key. Keep **English (US)** in your Input Sources and switch with `Super + Space`.

## Files in this repo

| File | What it is |
|---|---|
| `sd-mb-sindhi.mim` | M.B. Sindhi keyboard layout (m17n), same as in m17n-db |
| `sd-sla-sindhi.mim` | SLA Sindhi keyboard layout (m17n), same as in m17n-db |
| `sindhi-ibus.sh` | Script to install, update, check and remove |
| `docs/index.html` | Interactive guide (open it in a browser) |
| `images/` | Pictures used in this README |

## Related work

An XKB version of this layout (one character per key) is also possible. It cannot type the two-character keys, so the IBus version is the full one.

- **m17n-db:** both `.mim` files were added upstream in m17n-db 1.8.20 ([pull request #30](https://github.com/mike-fabian/m17n-db/pull/30)).

## Credits

- The **M.B. Sindhi** keyboard layout was developed by **Abdul-Majid Bhurgri** (www.bhurgri.com).
- The key positions follow the **MB Sindhi SK 2.0** keyboard layout.
- The **SLA Sindhi** layout is from the **Sindhi Language Authority (SLA)**, Pakistan (https://keyboard.sindhila.org/).
- This IBus version was made by **Naeem Ur Rahman Pechuho**.
- Thanks to **Mike Fabian**, maintainer of m17n-db, for reviewing and adding the keyboards to m17n-db.

## License

The two `.mim` files are under the **GNU LGPL 2.1 or later**, the same as m17n-db. The rest of this repo (script, guide, pictures) is under the MIT license.
