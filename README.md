<div align="center">

<img src="docs/cover.png" width="100%" alt="FPS Viewer: the Detailed and Compact overlays over a game, showing 144 FPS, CPU and RAM">

# FPS Viewer

**A featherweight frame-rate overlay for Windows 10 and 11.**<br>
Accurate FPS, CPU and memory in a small glassy card: no injection, no bloat, about 0.5 MB.

[![Latest release](https://img.shields.io/github/v/release/ShayorForYou/fps_viewer?label=download&color=8B5CF6)](https://github.com/ShayorForYou/fps_viewer/releases/latest)
[![CI](https://github.com/ShayorForYou/fps_viewer/actions/workflows/ci.yml/badge.svg)](https://github.com/ShayorForYou/fps_viewer/actions/workflows/ci.yml)
![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-22D3EE)
![Size](https://img.shields.io/badge/size-~0.5%20MB-10B981)

[**Download**](https://github.com/ShayorForYou/fps_viewer/releases/latest) · [Features](#features) · [Install](#install) · [Shortcuts](#shortcuts) · [FAQ](#faq) · [Build from source](#build-from-source)

</div>

---

## Features

### Three overlay styles

<img src="docs/styles.png" width="100%" alt="The Minimal, Compact and Detailed overlay styles side by side">

| Style | Shows |
|---|---|
| **Minimal** | FPS, nothing else |
| **Compact** | FPS · CPU · RAM on a single line |
| **Detailed** | The game's name, a large FPS figure, CPU and RAM, and a 4-second frame-time graph that marks stutters |

Switch styles instantly with <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd>.

### Accurate and safe with anti-cheat
- Reads the same GPU *present* events as PresentMon and CapFrameX, through Windows' built-in event tracing (ETW).
- **Never injects into games**, hooks them, or reads their memory. It runs as a separate window.
- DirectX 9, 10, 11 and 12 out of the box. Vulkan and OpenGL with one switch.

### Readable at a glance

<img src="docs/colors.png" width="100%" alt="Compact overlays in green at 138 FPS, amber at 94 FPS and red at 47 FPS">

- **Colors that mean something:** green at 90 % of your target frame rate or better, amber above 50 %, red below. *Auto* targets your monitor's refresh rate.
- **Whole-PC CPU and memory,** with RAM shown as used of total, for example *9.1 / 16 GB*.
- **Frame-time graph:** a flat line is smooth; red dots are stutters.

### Yours to arrange
- Six anchor points, or **drag it anywhere**, corners included. It remembers the spot and follows your game across monitors.
- Five accent themes: Aurora, Mint, Sunset, Ocean, Mono.
- Size from 60 to 200 % and opacity from 30 to 100 %.
- Optionally hidden from screenshots, recordings and streams.

<img src="docs/themes.png" width="100%" alt="The Detailed overlay in each of the five accent themes">

### Light on your PC
- About 0.5 MB, with no runtime to install.
- Draws its overlay on the CPU in a fraction of a millisecond, so it never competes with your game for the GPU.
- Runs in Windows *Efficiency mode* at below-normal priority.
- Updates 1, 2 or 4 times a second, with a *Battery saver* mode.
- *Hide when idle* and *Fullscreen games only* keep it out of the way when you're not gaming.
- No network access, no telemetry, no accounts.

---

## Install

Download from the [**latest release**](https://github.com/ShayorForYou/fps_viewer/releases/latest):

| File | Best for |
|---|---|
| **`FpsViewer-Setup-x64.exe`** (recommended) | Everyday use. Installs to Program Files, adds a Start menu entry, **opens without a UAC prompt** and can **start with Windows**. Uninstall from *Settings → Apps*. |
| `FpsViewer-x64.exe` | Portable. Nothing to install; just run it. It asks for administrator rights each time it opens and it starts with Windows if enabled from app settings. |

**Requirements:** 64-bit Windows 10 or 11.

> [!NOTE]
> Releases aren't code-signed yet, so Windows SmartScreen may say *"Windows protected your PC"*. Click **More info → Run anyway**.
> Each release includes `SHA256SUMS.txt` to verify your download:
> ```powershell
> Get-FileHash .\FpsViewer-Setup-x64.exe
> ```

### Getting started

1. Run the setup and keep **Start FPS Viewer when I sign in** ticked if you'd like it always ready.
2. FPS Viewer opens its settings once, then lives in the **tray**, next to the clock.
3. Start a game: the overlay appears as soon as the game draws frames.
4. Press <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>O</kbd> any time to change the style, colors or position.

---

## Shortcuts

| Keys | Action |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>F</kbd> | Show / hide the overlay |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>M</kbd> | Unlock the overlay to drag it, then press again to lock |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Cycle Minimal → Compact → Detailed |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>O</kbd> | Open settings |

---

## FAQ

<details>
<summary><b>Why does it need administrator rights?</b></summary>

Windows only lets elevated apps listen to the real-time graphics events FPS Viewer measures. The installed version is granted that once, during setup. After that it opens from the Start menu or at sign-in with no prompt. The portable exe asks each time it opens.
</details>

<details>
<summary><b>Will it get me banned by anti-cheat?</b></summary>

FPS Viewer doesn't inject code, hook the game or read its memory, which is what anti-cheat systems look for. It's a normal window drawn on top of the game, like Xbox Game Bar. No third-party tool can promise how every anti-cheat behaves. In games with strict anti-cheat (Valorant, FACEIT, ESEA), keep **Hide from screenshots & recordings** off. It's off by default.
</details>

<details>
<summary><b>The overlay doesn't appear in my game.</b></summary>

- Set the game to **borderless** or **windowed fullscreen**. Nothing can draw over true *exclusive* fullscreen in older DirectX 9 and 11 games.
- Vulkan or OpenGL game? Turn on **Vulkan & OpenGL support** in settings.
- With **Fullscreen games only** or **Hide when idle** on, the overlay only shows while a full-screen game is rendering.
- Make sure the overlay is switched on: <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>F</kbd>.
</details>

<details>
<summary><b>What do CPU and RAM measure?</b></summary>

The whole PC, not just the game: how busy your processor is across all cores, and how much memory is in use out of the total installed.
</details>

<details>
<summary><b>Where are my settings? How do I uninstall?</b></summary>

Settings and a small diagnostics log live in `%APPDATA%\FpsViewer`. Uninstall the installed version from **Settings → Apps → FPS Viewer**, which also removes its startup entry. For the portable exe, just delete it. Your settings folder is kept in both cases; delete it by hand if you want a clean slate.
</details>

---

## Build from source

FPS Viewer is written in Rust against the Win32 APIs (Direct2D, DirectWrite and ETW) using Microsoft's `windows` crate. The C runtime is linked statically, so the exe needs nothing but Windows.

### On Windows

Install [Rust](https://rustup.rs) and the *Visual Studio Build Tools* (workload "Desktop development with C++"), then:

```powershell
cargo build --release                # → target\release\FpsViewer.exe
.\installer\package.ps1              # → dist\: portable exe, installer, SHA256SUMS.txt (needs NSIS)
```

### From macOS or Linux (cross-compile)

```bash
brew install rustup llvm lld makensis   # or your distro's equivalents
rustup-init -y
rustup target add x86_64-pc-windows-msvc aarch64-pc-windows-msvc
cargo install cargo-xwin --locked       # fetches the MSVC CRT + Windows SDK libs on first use

./release.sh --unsigned                 # → dist/FpsViewer-x64.exe, dist/FpsViewer-Setup-x64.exe, SHA256SUMS.txt
cargo xwin build --release --target aarch64-pc-windows-msvc   # ARM64 build, exe only
```

`build.rs` compiles `assets/app.rc` (icon, manifest, version info) with `rc.exe` from the Windows SDK or `llvm-rc` (Homebrew's LLVM is found automatically; otherwise set `RC=/path/to/llvm-rc`).

### Elevation and command line

Real-time ETW sessions need administrator rights. The manifest is `asInvoker` and `main.rs` elevates on start: an exe under Program Files runs the **FPS Viewer Launcher** scheduled task (no UAC prompt); anywhere else it relaunches itself with `runas`. The scheduled tasks are only registered for an exe under Program Files, where non-admins can't replace the file.

| Flag | |
|---|---|
| `--background` | Start silently to the tray (used by *Start with Windows*) |
| `--install [--startup \| --no-startup]` | Register the launch task and set *Start with Windows* (installer) |
| `--uninstall` | Remove both scheduled tasks (uninstaller) |

### Code layout

```
src/
├─ main.rs          Entry point, elevation hand-off, installer command line, single-instance guard
├─ app.rs           App state, message loop, hotkeys, focus tracking, power/display events
├─ etw.rs           ETW real-time session; kernel-filtered present events; lock-light callback
├─ stats.rs         FPS, frame time, graph buckets (no allocations per update)
├─ overlay.rs       Click-through layered window, software-rendered (never touches the game's GPU)
├─ overlay_draw.rs  The three overlay styles + frame-time graph (shared with the settings preview)
├─ settings_ui.rs   Mica settings window: cards, toggles, segments, sliders, live preview
├─ gfx.rs           Direct2D/DirectWrite helpers, fonts, brush caches
├─ tray.rs          Tray icon + native dark context menu
├─ settings.rs      Settings model + JSON file
├─ sys.rs           Process names, monitors, CPU/RAM load, EcoQoS, working-set trim, startup task
└─ util.rs          Strings, QPC clock, log file, window-class helpers
installer/
├─ FpsViewer.nsi    NSIS installer: Program Files, Start menu, Apps entry, scheduled tasks
└─ package.ps1      Windows/CI packaging (portable exe + installer + checksums)
release.sh          macOS/Linux build + package (+ optional test signing)
```

### Branches and releases

| Branch | Purpose |
|---|---|
| `main` | Development. Every push is built by [CI](.github/workflows/ci.yml); the exe and setup are attached to the run as artifacts. |
| `production` | Releases. Every push builds both files and publishes a [GitHub Release](https://github.com/ShayorForYou/fps_viewer/releases) with notes from [`CHANGELOG.md`](CHANGELOG.md). |

To ship a new version:

1. Bump `version` in `Cargo.toml`. The exe's version info and the installer pick it up automatically.
2. Add a `## [x.y.z] - date` section to `CHANGELOG.md`.
3. Merge `main` into `production` and push. The release appears as `vX.Y.Z` a few minutes later.
