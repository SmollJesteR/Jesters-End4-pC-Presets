<div align="center">

<img src="assets/hero-banner.svg" alt="Jester's end4-pC Preset Collection" width="100%"/>

<br/>

[![OS](https://img.shields.io/badge/OS-Arch%20Linux-FF5C98?style=for-the-badge&logo=archlinux&logoColor=18131A&labelColor=18131A)](https://archlinux.org)
[![WM](https://img.shields.io/badge/WM-Hyprland-FFB8D2?style=for-the-badge&logo=wayland&logoColor=18131A&labelColor=18131A)](https://hyprland.org)
[![Shell](https://img.shields.io/badge/Shell-Quickshell%20end4--pC-FFD166?style=for-the-badge&labelColor=18131A)](https://github.com/pctrade/end4-pC)
[![Presets](https://img.shields.io/badge/Presets-Kotone%20P3P-FFF6F9?style=for-the-badge&labelColor=5D2940)](#featured-preset--kotone-shiomi-persona-3-portable-femc)

<p>
  <strong>Kumpulan preset & kustomisasi penuh <a href="https://github.com/pctrade/end4-pC">end4-pC</a> (Hyprland + Quickshell) milik <a href="https://github.com/SmollJesteR">@SmollJesteR</a>.</strong><br/>
  Dirancang secara end-to-end—mulai dari <em>UEFI Boot Splash</em>, <em>Plymouth Animation</em>, <em>GDM Login Screen</em>, <em>Lock Screen</em>, <em>Color Scheme</em>, hingga <em>Desktop Widgets & Live Animations</em>.
</p>

</div>

---

## Preset Index

| # | Preset | Theme / Vibe | Modes | Extras Included | Folder |
| :---: | :--- | :--- | :---: | :--- | :---: |
| **01** | **Kotone Shiomi (`P3P`)** | *Persona 3 Portable (FeMC)* — Hot Pink, Porcelain White, Obsidian & S.E.E.S. Gold | Light & Dark | Live Wallpaper, Custom Lock Screen, Infinite Persona Cut-In WebP, Candid Polaroids, GDM 51 Theme, UKI + Plymouth Boot Splash | [`presets/kotone-p3p`](presets/kotone-p3p) |

---

## Featured Preset — Kotone Shiomi (*Persona 3 Portable FeMC*)

<div align="center">
  <img src="presets/kotone-p3p/screenshots/cutin-anim.webp" alt="Infinite Persona Battle Cut-In Animation" width="88%"/>
  <br/>
  <sub><em>Real-time infinite looping Persona battle cut-in WebP running natively on the desktop via Quickshell <code>AnimatedImage</code>.</em></sub>
</div>

<br/>

### Desktop Showcase — Light & Dark Modes

<table>
  <tr>
    <td align="center" width="50%">
      <img src="presets/kotone-p3p/screenshots/desktop-light.png" alt="Kotone P3P Light Mode" width="100%"/>
      <br/>
      <strong>Porcelain Light Mode</strong><br/>
      <sub>Crisp porcelain cards, vibrant Kotone pink accents, Akali vertical Pixel Clock, animated cut-in & candid Polaroids.</sub>
    </td>
    <td align="center" width="50%">
      <img src="presets/kotone-p3p/screenshots/desktop-dark.png" alt="Kotone P3P Dark Mode" width="100%"/>
      <br/>
      <strong>Obsidian Dark Mode</strong><br/>
      <sub>Deep Persona charcoal surfaces, crisp white typography, Kotone pink highlights & warm S.E.E.S. gold.</sub>
    </td>
  </tr>
</table>

### Boot-to-Login Continuity (*UEFI → Plymouth → GDM → Lock Screen*)

<table>
  <tr>
    <td align="center" width="58%">
      <img src="presets/kotone-p3p/screenshots/lockscreen.png" alt="Dark Hour Crimson Moon Lock Screen & GDM Backdrop" width="100%"/>
      <br/>
      <strong>Lock Screen & GDM 51 Login Backdrop</strong><br/>
      <sub><em>Dark Hour — Crimson Edition</em> full moon + clockwork ring framing the centered clock & GDM login dialog.</sub>
    </td>
    <td align="center" width="42%">
      <img src="presets/kotone-p3p/screenshots/bootsplash.png" alt="Gekkoukan High School UKI & Plymouth Boot Splash" width="76%"/>
      <br/>
      <strong>UKI & Animated Plymouth Boot Splash</strong><br/>
      <sub>Recolored <em>Gekkoukan Private High School</em> crest with a 360° rotating Dark Hour clockwork ring.</sub>
    </td>
  </tr>
</table>

---

### Color Palette (`p3p-femc`)

| Role | Dark Mode | Light Mode | Character Inspiration |
| :--- | :---: | :---: | :--- |
| **Surface** | `#18131A` | `#FFF7FA` | Persona 3 Obsidian / Porcelain Paper |
| **Container** | `#241C26` | `#FDE6EF` | Sleek HUD Panels / Blossom Mist |
| **Primary Accent** | `#FF5C98` | `#D91E6A` | Kotone Shiomi Signature Hot Pink |
| **Secondary Accent** | `#FFB8D2` | `#E85690` | Sakura Blush Highlights |
| **Tertiary Accent** | `#FFD166` | `#D48806` | S.E.E.S. Energetic Gold |
| **Text (`on_surface`)** | `#FFF6F9` | `#24101A` | Crisp High-Contrast Ink |

---

## Quick Start

### 1. Clone the Repository
```bash
git clone https://github.com/SmollJesteR/Jesters-End4-pC-Presets.git
cd Jesters-End4-pC-Presets
```

### 2. Install the Kotone P3P Desktop Preset
```bash
chmod +x presets/kotone-p3p/install.sh
./presets/kotone-p3p/install.sh
```
This automatically installs:
- `P3P.json` into `~/.config/illogical-impulse/presets/`
- `p3p-femc.json` named color scheme into `~/.config/illogical-impulse/schemes/`
- All wallpapers, animated cut-in `.webp`, Tarot card, Crimson Moon, and Candid Polaroid assets into `~/Pictures/Wallpapers/`
- Multi-sticker + `AnimatedImage` support patch for `~/.config/quickshell/end4-pC/modules/ii/background/WidgetsLoader.qml`

Then select **`P3P`** from **end4-pC Settings → Presets** (or run `~/.config/quickshell/end4-pC/scripts/presets.sh --apply P3P`).

### 3. Optional Full-System Experience (Boot Splash & GDM Login)
```bash
# Custom Gekkoukan UKI Boot Splash + Animated Plymouth Theme (Arch Linux mkinitcpio UKI)
sudo ./presets/kotone-p3p/bootsplash/install.sh

# Custom GNOME 51 GDM Login Screen Theme (auto-backups stock gnome-shell-theme.gresource)
sudo ./presets/kotone-p3p/gdm/install.sh
```
> Both system installers create automatic backups and include a 1-command `uninstall.sh` rollback script.

<details>
<summary><strong>Generate Your Own Infinite Persona Cut-In WebP</strong></summary>

<br/>

Want to turn any other character cut-in PNG/TGA into an infinite 96-frame @ 30fps Persona battle cut-in WebP?
```bash
python3 shared/scripts/build_cutin_anim.py \
  --input /path/to/character_cutin.png \
  --output ~/Pictures/Wallpapers/kotone_p3p/custom_cutin_anim.webp
```
Requires Python 3 with `pillow` and `numpy`.

</details>

<details>
<summary><strong>Repository Structure</strong></summary>

```text
Jesters-End4-pC-Presets/
├── assets/
│   └── hero-banner.svg
├── shared/
│   ├── quickshell-patch/
│   │   ├── WidgetsLoader.qml
│   │   └── multi-sticker-animated.patch
│   └── scripts/
│       └── build_cutin_anim.py
└── presets/
    └── kotone-p3p/
        ├── install.sh
        ├── P3P.json
        ├── p3p-femc.json
        ├── assets/          # Live wallpaper, lockscreen, animated WebP cut-in, Polaroids, etc.
        ├── screenshots/     # Light/Dark desktop, lockscreen, bootsplash, animated preview
        ├── bootsplash/      # UKI BMP + animated Plymouth theme + install/uninstall
        └── gdm/             # GNOME 51 GDM CSS + dconf + assets + install/uninstall
```

</details>

---

## Credits & Disclaimer

> **Fan-Made & Non-Commercial:** All presets in this repository are personal, non-commercial creative showcases built for the Linux ricing community. Not affiliated with or endorsed by ATLUS / SEGA.

- **Shell & Preset Framework:** [pctrade/end4-pC](https://github.com/pctrade/end4-pC) & [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland)
- **Persona 3 Portable / Kotone Shiomi IP:** © ATLUS. © SEGA. All character names, logos, and original artwork belong to their respective copyright holders.
- **Community FeMC Reference:** [MadMax1960/Femc-Reloaded-Project](https://github.com/MadMax1960/Femc-Reloaded-Project)
- **Code & Configuration License:** Original scripts, JSON presets, CSS stylesheets, and QML patches are licensed under the [MIT License](LICENSE). Third-party artwork and media remain the property of their respective creators—if you are a rights holder and would like an asset credited differently or removed, please open an issue.
