<div align="center">

<img src="assets/hero-banner.svg" alt="Jester's end4-pC Preset Collection — Persona Trilogy" width="100%"/>

<br/>

[![OS](https://img.shields.io/badge/OS-Arch%20Linux-18E8F5?style=for-the-badge&logo=archlinux&logoColor=0A0D18&labelColor=0A0D18)](https://archlinux.org)
[![WM](https://img.shields.io/badge/WM-Hyprland-FF5C98?style=for-the-badge&logo=wayland&logoColor=0A0D18&labelColor=0A0D18)](https://hyprland.org)
[![Shell](https://img.shields.io/badge/Shell-Quickshell%20end4--pC-FFD600?style=for-the-badge&logoColor=0A0D18&labelColor=0A0D18)](https://github.com/pctrade/end4-pC)
[![Presets](https://img.shields.io/badge/Persona%20Trilogy-3%20Full%20Presets-FFFDF4?style=for-the-badge&labelColor=1B2440)](#trilogy-architecture-matrix)

<p>
  <strong>Kumpulan preset &amp; kustomisasi penuh <a href="https://github.com/pctrade/end4-pC">end4-pC</a> (Hyprland + Quickshell) milik <a href="https://github.com/SmollJesteR">@SmollJesteR</a>.</strong><br/>
  Setiap preset dirancang sebagai <em>dunia yang benar-benar terpisah</em>—berbeda total mulai dari <strong>layout widget</strong>, <strong>gaya &amp; posisi navbar</strong>, <strong>dock</strong>, <strong>custom XCursor</strong>, <strong>kurva animasi Hyprland</strong>, <strong>audio visualizer</strong>, hingga <strong>UEFI UKI Boot Splash, Plymouth &amp; GDM</strong>.
</p>

<p>
  <a href="#01--kotone-shiomi-persona-3-portable-femc"><strong>01 · Kotone P3P</strong></a> &nbsp;✦&nbsp;
  <a href="#02--makoto-yuki--wonder-p3r--p5x-met-by-moonlight"><strong>02 · Makoto × P5X</strong></a> &nbsp;✦&nbsp;
  <a href="#03--yu-narukami-persona-4-revival-midnight-channel"><strong>03 · Yu P4 Revival</strong></a> &nbsp;✦&nbsp;
  <a href="#quick-start--installation"><strong>Install Guide</strong></a>
</p>

</div>

---

## Trilogy Architecture Matrix

> *Switching presets via `presets.sh --apply <Name>` doesn't just swap wallpapers—it live-transforms your **Hyprland animations**, **window rounding & borders**, **custom XCursor theme**, **Dark/Light color mode**, **navbar architecture**, **dock placement**, and **live desktop WebP animations**.*

| Layer | **01 · Kotone (`P3P`)** | **02 · Makoto × Wonder (`P3RxP5X`)** | **03 · Yu Narukami (`P4_Revival`)** |
| :--- | :--- | :--- | :--- |
| **Theme & Lore** | *Persona 3 Portable (FeMC)* — Energetic Pop & Porcelain | *P3R × P5X "Met by Moonlight"* — *Memento Mori* & *Sea of Souls* | *Persona 4 Revival* — *Midnight Channel* & *Reach Out to the Truth* |
| **Widget Layout** | Left Architectural Grid (`x: 40–892`) | Split-Wing HUD (Vertical Left Spine + Right Editorial Wing) | Right-Dominant Broadcast Stage (`x: 584–1844`, Yu on Left) |
| **Navbar (`bar`)** | Top · **M3 Hug** (`cornerStyle: 4`) · Outer Screen Frame | Top · **Floating Segmented HUD** (`cornerStyle: 1`) · Clockwork `ticks` | **Bottom** (`bar.bottom: true`) · **Split Hug** (`cornerStyle: 6`) · Capsule `gnome` |
| **Dock** | Bottom · Float (`radius: 24`) · Monochrome Icons | Bottom · **Hug Bezel** (`radius: 12`) · Cyan Border · Full-Color | **Right Edge Vertical** (`position: right`, `radius: 8`) · Yellow Border |
| **Custom XCursor** | `Bibata-Modern-Classic` (24px) | **`P3R-DarkHour`** (28px Crystal Cyan + Spinning Dark Hour Ring) | **`P4G-MidnightTV`** (28px Golden Yellow + SMPTE Rainbow Wheel) |
| **Hyprland Anim** | `niri` (Slide + Vertical Workspace) | **`p3r` (*Sea of Souls*)** (`popin 82%` + `slidefade 18%` fluid) | **`p4g` (*TV-Snap*)** (`popin 68%` CRT snap + channel-flip `slide`) |
| **Window Frame** | Soft Rounded (`rounding: 20`, `2px` border) | Crystalline Glass (`rounding: 8`, `blur: 6`, `2px` cyan) | Retro-Pop TV (`rounding: 4`, bold `3px` golden yellow) |
| **Visualizer** | `dots` | `aurora` (Underwater Caustic Shader) | `mirror` (Symmetrical Broadcast Oscilloscope) |
| **System Extras** | UKI + Plymouth + **GDM 51 Theme** + Lock Screen | **UKI + 45-Frame Plymouth** + Lock Screen + Dual Cut-Ins | **Animated CRT TV** + Yu Cut-In + Chie Monitor + Lock Screen |
| **Folder** | [`presets/kotone-p3p`](presets/kotone-p3p) | [`presets/p3r-p5x`](presets/p3r-p5x) | [`presets/p4-revival`](presets/p4-revival) |

<div align="center">
  <img src="assets/trilogy-palettes.svg" alt="Persona Trilogy Color Palettes" width="100%"/>
</div>

---

<a id="01--kotone-shiomi-persona-3-portable-femc"></a>

<p align="center">
  <img src="assets/chapter-p3p.svg" alt="01 — Kotone Shiomi Persona 3 Portable" width="100%"/>
</p>

<div align="center">
  <img src="presets/kotone-p3p/screenshots/cutin-anim.webp" alt="Kotone Shiomi Infinite Persona Cut-In" width="84%"/>
  <br/>
  <sub><em>Infinite 96-frame Persona battle cut-in WebP running natively on the desktop via Quickshell <code>AnimatedImage</code>.</em></sub>
</div>

<br/>

<table>
  <tr>
    <td align="center" width="50%">
      <img src="presets/kotone-p3p/screenshots/desktop-light.png" alt="Kotone P3P Light Mode" width="100%"/>
      <br/><strong>Porcelain Light Mode</strong><br/>
      <sub>Crisp porcelain cards, vibrant Kotone pink accents, Akali vertical Pixel Clock, animated cut-in &amp; candid Polaroids.</sub>
    </td>
    <td align="center" width="50%">
      <img src="presets/kotone-p3p/screenshots/desktop-dark.png" alt="Kotone P3P Dark Mode" width="100%"/>
      <br/><strong>Obsidian Dark Mode</strong><br/>
      <sub>Deep Persona charcoal surfaces, crisp white typography, Kotone pink highlights &amp; S.E.E.S. gold accents.</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="presets/kotone-p3p/screenshots/lockscreen.png" alt="Kotone Dark Hour Lock Screen & GDM Backdrop" width="100%"/>
      <br/><strong>Lock Screen &amp; GDM 51 Login Backdrop</strong><br/>
      <sub><em>Dark Hour — Crimson Edition</em> full moon + clockwork bezel framing the lock clock &amp; GDM login dialog.</sub>
    </td>
    <td align="center" width="50%">
      <img src="presets/kotone-p3p/screenshots/bootsplash.png" alt="Gekkoukan P3P FeMC UKI Boot Splash" width="52%"/>
      <br/><strong>Gekkoukan UKI &amp; Animated Plymouth</strong><br/>
      <sub>Recolored <em>Gekkoukan Private High School</em> crest with 360° rotating Dark Hour clockwork ring.</sub>
    </td>
  </tr>
</table>

---

<a id="02--makoto-yuki--wonder-p3r--p5x-met-by-moonlight"></a>

<p align="center">
  <img src="assets/chapter-p3r.svg" alt="02 — Makoto Yuki x Wonder Persona 3 Reload x P5X" width="100%"/>
</p>

<div align="center">
  <img src="presets/p3r-p5x/screenshots/desktop-dark.png" alt="Persona 3 Reload x P5X Desktop Showcase" width="100%"/>
  <br/>
  <sub><em>Split-Wing Tactical HUD • Floating Segmented Top Bar with clockwork ticks • Vertical Resources/Timers Spine • <code>MAKOTO</code> &amp; <code>S.E.E.S. 3</code> right editorial wing • Bottom-Hug Crystalline Dock.</em></sub>
</div>

<br/>

<table>
  <tr>
    <td align="center" width="50%">
      <img src="presets/p3r-p5x/screenshots/makoto-cutin.webp" alt="Makoto Yuki Animated P3R Battle Cut-In" width="100%"/>
      <br/><strong>Makoto Yuki P3R Battle Cut-In</strong><br/>
      <sub>40-frame animated WebP with pulsing electric cyan eye aura, crystal shards &amp; diagonal glint sweep.</sub>
    </td>
    <td align="center" width="50%">
      <img src="presets/p3r-p5x/screenshots/dual-cutin.webp" alt="Makoto x Wonder Mirror Shard Cut-In" width="100%"/>
      <br/><strong>Makoto × Wonder Mirror Shard Cut-In</strong><br/>
      <sub>36-frame crossover WebP reflecting Wonder inside Makoto's glass shard with a P5X crimson slash.</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="56%">
      <img src="presets/p3r-p5x/screenshots/lockscreen.png" alt="P3R x P5X Underwater Glass Lock Screen" width="100%"/>
      <br/><strong>Sea of Souls Lock Screen</strong><br/>
      <sub>Calm abyssal ultramarine center for maximum legibility, framed by underwater caustics &amp; shattered glass shards.</sub>
    </td>
    <td align="center" width="44%">
      <img src="presets/p3r-p5x/screenshots/bootsplash.png" alt="P3R x P5X UKI Boot Splash" width="58%"/>
      <br/><strong>P3R × P5X UKI &amp; Animated Plymouth</strong><br/>
      <sub>Quartered Partner Story emblem, luminous cyan full moon, P5X crimson rift &amp; 45-frame orbiting clockwork ring.</sub>
    </td>
  </tr>
</table>

<div align="center">
  <img src="presets/p3r-p5x/screenshots/cursor-preview.png" alt="P3R-DarkHour Custom XCursor Theme" width="66%"/>
  <br/>
  <sub><strong><code>P3R-DarkHour</code> Custom XCursor Theme</strong> — faceted abyssal cobalt &amp; electric cyan crystal pointer with P5X crimson glint &amp; 12-frame spinning Dark Hour loader.</sub>
</div>

---

<a id="03--yu-narukami-persona-4-revival-midnight-channel"></a>

<p align="center">
  <img src="assets/chapter-p4r.svg" alt="03 — Yu Narukami Persona 4 Revival" width="100%"/>
</p>

<div align="center">
  <img src="presets/p4-revival/screenshots/desktop-dark.png" alt="Persona 4 Revival Desktop Showcase" width="100%"/>
  <br/>
  <sub><em>Right-Dominant Midnight Channel Broadcast Layout • Bottom Split-Hug Navbar with capsule workspaces • Right-Edge Vertical Dock • <code>CH.04 // CHIE</code> Monitor • Sun-Mask Tarot Card • Live CRT TV.</em></sub>
</div>

<br/>

<table>
  <tr>
    <td align="center" width="64%">
      <img src="presets/p4-revival/screenshots/yu-cutin.webp" alt="Yu Narukami Animated P4G Battle Cut-In" width="100%"/>
      <br/><strong>Yu Narukami P4G Battle Cut-In</strong><br/>
      <sub>36-frame animated WebP with SMPTE rainbow bars, ink-black speedlines, CRT scanlines &amp; rainbow-glasses flash.</sub>
    </td>
    <td align="center" width="36%">
      <img src="presets/p4-revival/screenshots/crt-tv-anim.webp" alt="Animated Wooden CRT TV with Investigation Team Vinyl" width="64%"/>
      <br/><strong>Animated Wooden CRT TV + Vinyl</strong><br/>
      <sub>24-frame WebP with rolling CRT scanline bar &amp; pulsing Midnight Channel ON AIR LED.</sub>
    </td>
  </tr>
</table>

<table>
  <tr>
    <td align="center" width="54%">
      <img src="presets/p4-revival/screenshots/lockscreen.png" alt="Persona 4 Revival Midnight Channel Lock Screen" width="100%"/>
      <br/><strong>Midnight Channel Lock Screen</strong><br/>
      <sub>Deep CRT obsidian center framed by electric yellow slashes, houndstooth stripes &amp; misty SMPTE bars.</sub>
    </td>
    <td align="center" width="46%">
      <img src="presets/p4-revival/screenshots/cursor-preview.png" alt="P4G-MidnightTV Custom XCursor Theme" width="100%"/>
      <br/><strong><code>P4G-MidnightTV</code> Custom XCursor Theme</strong><br/>
      <sub>Vibrant P4 yellow &amp; manga ink-black pointer featuring Yu's rainbow glasses stripe &amp; 12-frame spinning SMPTE color-wheel loader.</sub>
    </td>
  </tr>
</table>

---

<a id="quick-start--installation"></a>

## Quick Start & Installation

### 1. Clone the Repository
```bash
git clone https://github.com/SmollJesteR/Jesters-End4-pC-Presets.git
cd Jesters-End4-pC-Presets
```

### 2. Install Any Preset (or All Three!)
```bash
# Preset 01 — Kotone Shiomi (Persona 3 Portable FeMC)
chmod +x presets/kotone-p3p/install.sh && ./presets/kotone-p3p/install.sh

# Preset 02 — Makoto Yuki × Wonder (Persona 3 Reload × P5X)
chmod +x presets/p3r-p5x/install.sh && ./presets/p3r-p5x/install.sh

# Preset 03 — Yu Narukami (Persona 4 Revival)
chmod +x presets/p4-revival/install.sh && ./presets/p4-revival/install.sh
```

Then switch worlds seamlessly anytime via **end4-pC Settings → Presets** or CLI:
```bash
~/.config/quickshell/end4-pC/scripts/presets.sh --apply P3P
~/.config/quickshell/end4-pC/scripts/presets.sh --apply P3RxP5X
~/.config/quickshell/end4-pC/scripts/presets.sh --apply P4_Revival
```

### 3. Optional Full-System Themes (Boot Splash & GDM Login)
```bash
# Persona 3 Reload × P5X UKI Boot Splash + 45-Frame Animated Plymouth
sudo ./presets/p3r-p5x/bootsplash/install.sh

# Kotone P3P FeMC Gekkoukan UKI Boot Splash + Animated Plymouth
sudo ./presets/kotone-p3p/bootsplash/install.sh

# Kotone P3P FeMC GNOME 51 GDM Login Screen Theme
sudo ./presets/kotone-p3p/gdm/install.sh
```
> Every system installer creates automatic backups and ships with a 1-command `uninstall.sh` rollback script.

<details>
<summary><strong>Repository Structure &amp; Included Shared Patches</strong></summary>

```text
Jesters-End4-pC-Presets/
├── assets/
│   ├── hero-banner.svg                  # Tri-Persona diagonal trilogy hero banner
│   ├── trilogy-palettes.svg             # Side-by-side color swatch cards
│   ├── chapter-p3p.svg                  # Chapter 01 header (Kotone P3P)
│   ├── chapter-p3r.svg                  # Chapter 02 header (Makoto × Wonder P3R×P5X)
│   └── chapter-p4r.svg                  # Chapter 03 header (Yu P4 Revival)
├── shared/
│   ├── quickshell-patch/
│   │   ├── WidgetsLoader.qml            # Multi-sticker + native AnimatedImage WebP support
│   │   ├── multi-sticker-animated.patch
│   │   └── persona-per-preset-sync.patch # Auto-syncs custom cursors, p3r/p4g animations & dark/light mode
│   └── scripts/
│       └── build_cutin_anim.py          # Build custom infinite Persona battle cut-in WebPs
└── presets/
    ├── kotone-p3p/                      # 01 · P3P.json + p3p-femc.json + assets + bootsplash + GDM 51
    ├── p3r-p5x/                         # 02 · P3RxP5X.json + p3r-reload.json + assets + P3R-DarkHour cursor + bootsplash
    └── p4-revival/                      # 03 · P4_Revival.json + p4-revival.json + assets + P4G-MidnightTV cursor
```

</details>

---

## Credits & Disclaimer

> **Fan-Made & Non-Commercial:** All presets in this repository are personal, non-commercial creative showcases built for the Linux ricing community. Not affiliated with or endorsed by ATLUS / SEGA / Perfect World Games.

- **Shell & Preset Framework:** [pctrade/end4-pC](https://github.com/pctrade/end4-pC) & [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland)
- **Persona 3 Portable / Persona 3 Reload / Persona 4 Golden & Revival / Persona 5: The Phantom X IP:** © ATLUS. © SEGA. All characters, logos, and original artwork belong to their respective copyright holders.
- **Community FeMC Reference:** [MadMax1960/Femc-Reloaded-Project](https://github.com/MadMax1960/Femc-Reloaded-Project)
- **Code & Configuration License:** Original scripts, JSON presets, SVG banners, XCursor builders, CSS stylesheets, and QML patches are licensed under the [MIT License](LICENSE). Third-party artwork remains the property of its respective creators—if you are a rights holder and would like an asset credited differently or removed, please open an issue.
