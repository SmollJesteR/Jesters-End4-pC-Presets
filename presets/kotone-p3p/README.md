# Kotone Shiomi — Persona 3 Portable (FeMC) Preset

Complete **Persona 3 Portable (FeMC)** custom preset for **Arch Linux + Hyprland + Quickshell (`end4-pC`)**.

## Highlights
- **Main Live Wallpaper:** `kotone-shiomi-persona-3.1920x1080.mp4` (`mpvpaper` hardware decode)
- **Custom Lock Screen:** *Dark Hour — Crimson Edition* (`kotone-p3p-lockscreen.png`)
- **Custom Color Scheme (`p3p-femc.json`):** Full Dark & Light mode support synchronized across Quickshell, GTK 3/4, Qt/KDE, Hyprland, Fuzzel, and Kitty
- **Animated Battle Cut-In:** 96-frame @ 30fps infinite looping RGBA WebP (`kotone_cutin_anim.webp`)
- **Curated 6-Photo Layout:** 4 left visuals (Crimson Moon, Persona Tarot Card, angled wide-eyed cut-in, wide animated battle cut-in) + 2 right Candid Polaroid scrapbook prints (`way of life` & `kotone #22`)
- **Optional System Modules:**
  - `bootsplash/` — Custom *Gekkoukan Private High School* UKI BMP + 360° rotating Dark Hour Plymouth theme
  - `gdm/` — Matching GNOME 51 GDM login screen theme + Kotone AccountsService avatar

## Install
```bash
./install.sh
```
For boot splash and GDM login screen:
```bash
sudo ./bootsplash/install.sh
sudo ./gdm/install.sh
```
