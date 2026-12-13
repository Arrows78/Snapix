<div align="center">

<img src="docs/icon.png" alt="Snapix app icon" width="128">

# 📸 Snapix

**A menu-bar screenshot, annotation and OCR tool for macOS.**

![GitHub last commit](https://img.shields.io/github/last-commit/Arrows78/Snapix?style=for-the-badge&color=FD8494&logoColor=D9E0EE&logo=github)
![GitHub commit activity](https://img.shields.io/github/commit-activity/m/Arrows78/Snapix?style=for-the-badge&color=FF6022&logoColor=D9E0EE&logo=git)
![GitHub repo size](https://img.shields.io/github/repo-size/Arrows78/Snapix?style=for-the-badge&color=FECB02&logoColor=D9E0EE&logo=databricks)
![GitHub code size in bytes](https://img.shields.io/github/languages/code-size/Arrows78/Snapix?style=for-the-badge&color=5A59AD&logoColor=D9E0EE&logo=sublimetext)
![Github open issues](https://img.shields.io/github/issues/Arrows78/Snapix?style=for-the-badge&color=D9E0EE&logoColor=D9E0EE&logo=jira)

[![Swift](https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=D9E0EE)](https://www.swift.org/)
[![macOS](https://img.shields.io/badge/macOS-14%2B-000000?style=for-the-badge&logo=apple&logoColor=D9E0EE)](https://www.apple.com/macos/)
[![SwiftUI](https://img.shields.io/badge/SwiftUI-AppKit-0D96F6?style=for-the-badge&logo=swift&logoColor=D9E0EE)](https://developer.apple.com/xcode/swiftui/)
[![CI](https://img.shields.io/github/actions/workflow/status/Arrows78/Snapix/ci.yml?branch=main&style=for-the-badge&label=CI&logo=githubactions&logoColor=D9E0EE)](https://github.com/Arrows78/Snapix/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-CBA6F7?style=for-the-badge&logo=opensourceinitiative&logoColor=D9E0EE)](LICENSE)

</div>

**Snapix** captures your screen, lets you annotate and polish the result, and reads the text out of it. It lives in the menu bar and answers to global hotkeys: area, window, fullscreen and scrolling captures, an editor with arrows, blur, spotlight, counters and a backdrop, OCR and QR codes, a colour picker and a contrast checker, pinned screenshots and a library of everything you captured.

> [!NOTE]
> Snapix runs on your Mac: no account, no analytics, nothing sent to the author. The only network calls are the optional upload to an HTTP endpoint or S3 bucket **you** configure, the optional *Custom server* text recognition (it receives the captured image, only if you switch the engine to it) and the update check, which asks GitHub for the latest release once a day at launch (switch it off in **Settings › About**) or when you click *Check for updates…*. Only the version number is asked for; nothing about you is sent. See [What leaves your Mac](#-what-leaves-your-mac).

## ✨ Features

The highlights below; the full list is in [`docs/FEATURES.md`](docs/FEATURES.md).

### 📷 Capture

- **Area, window, fullscreen**: frozen screen, pixel loupe and live W×H, or hover to pick a window.
- **Application and interface element**: capture every window of an app, or one button or panel by its bounds.
- **Delayed and repeat**: a 3 to 15 s timer, or repeat the last area.
- **Scrolling capture**: automatic or manual, up or down, with a live preview.
- **Screen recording**: area, window or screen to MP4 or GIF, with audio, camera bubble, click rings and keystrokes.
- **Recording review**: trim, change speed (0.5× to 4×), mute or turn it into a GIF.
- **Capture options**: pointer, window shadow, HEIC, file name templates, hidden desktop icons.

### ✏️ Editor

- **16 tools, one key each**: arrow, rectangle, oval, line, freehand, text, highlighter, blur, spotlight, counter, ruler, crop and more.
- **Backdrop** (`K`): padding, radius, shadow, gradient, wallpapers and up to 20 saved styles.
- **Style presets**: four built-in looks plus your own, and each tool remembers its last style.
- **Hide sensitive data**: finds emails, card numbers, IBANs, phone numbers, tokens and IP addresses and pixelates them.
- **Remove background**: isolates the main subject on a transparent background, on-device.
- **Layers sidebar**: select, reorder and delete every annotation.
- **Image tools**: resize, rotate, flip, crop, add empty space, join another capture, watermark.

### 🗂️ Library

- **Everything in one window**: screenshots and recordings, filtered by type.
- **History limit**: the last 200 captures by default, with optional auto-delete after 7, 30 or 90 days.
- **Text search**: find a screenshot by the words it contains.
- **Combine**: join selected captures vertically or horizontally.

### 🔎 Analysis

- **OCR and QR codes**: Vision, from a dragged area or the editor.
- **Custom OCR server**: optional, any chat-completions endpoint with image input.
- **Colour picker**: HEX, RGB, CSS, HSL, Swift, C#, Android and UIKit.
- **Colour statistics**: average, darkest, lightest and dominant colours.
- **Contrast checker**: WCAG ratio and APCA Lc.

### 📤 Output

- **Copy, save, share**: PNG, JPEG, HEIC or PDF, plus the system share sheet.
- **Upload**: your own HTTP endpoint or S3-compatible storage, with presigned or public links.
- **Quick Access**: a floating preview after each capture, with swipe actions and a strip of your latest captures.
- **Pin to screen**: keep a screenshot floating, resizable and with adjustable opacity.
- **config.toml and backup**: readable settings file, export and import of preferences.
- **Languages**: English and French.

### 🤖 For AI apps

- **MCP server**: `Snapix --mcp` speaks the Model Context Protocol over stdio (JSON-RPC 2.0, no dependency). Its tools start the same actions as the URL scheme: screenshots (area, window, fullscreen…), scrolling capture, recording, text recognition, colour picker, Library, with `then` to copy, save, edit or pin the result. They go to the running Snapix, or launch it.
- **You stay in control**: a capture still needs you at the screen (drag an area, grant Screen Recording), and the tools obey the **URL scheme** switch in Settings. `recent_captures` lists the latest files so an agent can read them.

## ⌨️ Default shortcuts

| Shortcut | Action |
| --- | --- |
| `⇧⌘1` | Fullscreen screenshot |
| `⇧⌘2` | Area capture |
| `⇧⌘6` | Show Quick Access |
| `⇧⌘7` | Capture any window |
| `⇧⌘8` | Recognize text / QR code |
| `⇧⌘9` | Scrolling capture |
| `⇧⌘0` | Delayed screenshot |

Every other action (active window, application, interface element, repeat last area, upward and manual scrolling, recording, colour picker, contrast checker, open from clipboard, Library, edit last capture…) has no default shortcut: assign one in **Settings › Shortcuts**, or call it from the URL scheme below. Turn off the macOS screenshot shortcuts in **System Settings › Keyboard › Keyboard Shortcuts › Screenshots** if they clash.

### 🔗 URL scheme

`snapix://` followed by one of: `area`, `fullscreen`, `window`, `active-window`, `application`, `element`, `delayed`, `repeat`, `scrolling`, `scrolling-up`, `scrolling-manual`, `record`, `record-fullscreen`, `record-window`, `record-gif`, `ocr`, `cutout`, `pick-color`, `contrast`, `clipboard`, `last-capture`, `quick-access`, `library`, `shortcuts`, `preferences`, `home`.

Capture actions accept an optional `?then=copy,save,edit,pin,preview`. Links can be switched off in Settings.

```bash
open "snapix://area?then=copy"
```

### 🤖 MCP server

`Snapix --mcp` is a [Model Context Protocol](https://modelcontextprotocol.io) server on standard input and output, for AI apps such as Claude Desktop, Claude Code or Cursor. It needs no network and no dependency. Add it to the app's MCP settings (`Snapix --mcp-config` prints the block):

```json
{
  "mcpServers": {
    "snapix": { "command": "/Applications/Snapix.app/Contents/MacOS/Snapix", "args": ["--mcp"] }
  }
}
```

| Tool | What it does |
| --- | --- |
| `capture_screen` | `mode`: `area`, `fullscreen`, `window`, `active-window`, `application`, `element`, `delayed`, `repeat`. Optional `then`: `copy`, `save`, `edit`, `pin`, `preview`. |
| `scrolling_capture` | `mode`: `down`, `up`, `manual`. Optional `then`. |
| `record_screen` | `mode`: `area`, `fullscreen`, `window`, `gif`. Calling it again stops the recording. |
| `recognize_text`, `remove_background` | Drag an area, then read its text and QR codes, or cut out its subject (on-device). |
| `pick_color`, `check_contrast` | The colour picker and the contrast checker. |
| `edit_clipboard_image`, `edit_last_capture` | Open the clipboard image, or the latest capture, in the editor. |
| `show_quick_access`, `open_library`, `show_shortcuts`, `open_settings`, `show_window` | Open the matching window. |
| `recent_captures` | The files of the latest captures (`limit` 1 to 50), newest first. |

A tool returns as soon as the action starts: it does not wait for you to drag an area, and it cannot return the picture. Say where the result goes with `then`, then read it with `recent_captures`. If Snapix is not running, it is launched by macOS (it must be installed). `./scripts/check_mcp.py` runs a real exchange against the built binary.

## 🔐 Permissions

| Permission | Used by | Why |
| --- | --- | --- |
| Screen Recording | Every capture and recording | Read the pixels of the screen. |
| Accessibility | Interface element capture, automatic scrolling capture | Read interface elements under the pointer and send the synthetic scroll events. |
| Microphone | Screen recording (optional) | Record your voice. Asked the first time you turn it on. |
| Camera | Screen recording (optional) | Show the camera bubble. Asked the first time you turn it on. |

The optional keystroke display listens to key presses system-wide, so macOS may also ask you to allow Snapix under **Input Monitoring**.

## 🧱 Technology stack

| Area | Technologies |
| --- | --- |
| Language | Swift 6 (language mode 6, strict concurrency, main-actor default isolation), Swift Package, no Xcode project |
| User interface | AppKit (menu bar, panels, overlays, canvas), SwiftUI (preferences, options) |
| Capture and recording | ScreenCaptureKit, AVFoundation, ImageIO (GIF) |
| Recognition | Vision (text, QR codes and barcodes) |
| Persistence | `UserDefaults` for settings, PNG files for the Library, Keychain for secrets |
| Testing | Swift Testing (`swift test`) for the pure logic, a built-in non-interactive self-test (`--selftest`) for drawing and formats |
| AI apps | MCP server on stdio (`--mcp`), no dependency |

## 📦 Installation

### Homebrew

```bash
brew install arrows78/snapix/snapix
```

Use the full name: Homebrew 7 only loads casks from third-party taps you trust, and naming the tap in the command trusts that cask. If you ran `brew tap arrows78/snapix` first, run `brew trust --tap arrows78/snapix` before installing. Update with `brew upgrade --cask snapix`; `brew uninstall --zap --cask snapix` also removes its settings. The tap is [`Arrows78/homebrew-snapix`](https://github.com/Arrows78/homebrew-snapix).

### Download

Grab `Snapix-<version>.zip` from the [latest release](https://github.com/Arrows78/Snapix/releases/latest), unzip it and move **Snapix.app** to `/Applications`. Releases are universal (Apple Silicon and Intel) and need macOS 14 or later.

> [!WARNING]
> Releases are signed ad hoc, not notarised, so macOS blocks the first launch. Open **System Settings › Privacy & Security** and click **Open Anyway**, or run `xattr -dr com.apple.quarantine /Applications/Snapix.app`.

On first launch, grant **Screen Recording** (and **Accessibility** for interface element and automatic scrolling captures) in System Settings.

### Build from source

You need macOS 14 or later and [Xcode](https://developer.apple.com/xcode/) with its command-line tools.

```bash
git clone git@github.com:Arrows78/Snapix.git
cd Snapix
./build.sh        # -> build/Snapix.app
open build/Snapix.app
```

Or build and install into `/Applications` in one go (quits the running copy and relaunches; `--no-launch` to skip the relaunch):

```bash
./install.sh
```

> [!TIP]
> `build.sh` signs with a local identity named `Snapix Local Signing` when your keychain has one, and falls back to an ad-hoc signature otherwise. An ad-hoc signature changes on every build, so macOS asks for the permissions again after each rebuild. Create a self-signed code-signing certificate with that name (or set `SNAPIX_SIGN_IDENTITY`) to keep them.

## 🛠️ Scripts

<details>
<summary>Build, test and release commands</summary>

| Command | Description |
| --- | --- |
| `./build.sh` | Builds `build/Snapix.app`. `SNAPIX_UNIVERSAL=1` builds for Apple Silicon and Intel; `SNAPIX_SIGN_IDENTITY` picks the signing identity. |
| `./install.sh [--no-launch]` | Builds, installs into `/Applications` and relaunches. |
| `./scripts/ci.sh` | The same checks as CI: release tool tests, release files check, translations check, `swift test`, the build, the MCP check, then the self-test. |
| `swift test` | The Swift Testing suites in `Tests/SnapixTests` (crop geometry, redaction, `config.toml`, style presets, colours, settings backup, update parsing, MCP). |
| `python3 scripts/check_l10n.py` | Fails when `fr.lproj` and `en.lproj` differ in keys or placeholders, or when a text in the code has no entry. |
| `python3 scripts/check_mcp.py [binary]` | Starts `Snapix --mcp` and checks a real JSON-RPC exchange (initialize, tools/list, tools/call, errors). |
| `build/Snapix.app/Contents/MacOS/Snapix --mcp` | Runs the MCP server over stdio (what an AI app starts). `--mcp-config` prints the settings block. |
| `./scripts/live_checks.sh` | Checks that need a real screen or a network peer (recording, window capture, S3 and custom OCR against mock servers). Needs Screen Recording; not part of CI. |
| `build/Snapix.app/Contents/MacOS/Snapix --selftest <dir>` | Non-interactive checks (stitching, rendering, snapping, preview placement, curved arrows, contrast, formats, undo), writing sample images to `<dir>`. |
| `swift Resources/make_icon.swift <out.png>` | Renders the 1024 px app icon. |
| `scripts/render_cask.sh VERSION SHA256` | Prints the Homebrew cask of a release (used by the release workflow). |
| `python3 scripts/release.py prepare` | Next version, version bump and changelog from the commit messages. |

To publish a release, see [`docs/RELEASING.md`](docs/RELEASING.md).

</details>

## 📂 Project structure

<details>
<summary>Source tree</summary>

```text
Snapix/
├── Package.swift          # Swift 6 package: the app and its test target
├── build.sh               # Builds and signs build/Snapix.app
├── install.sh             # Builds, installs into /Applications, relaunches
├── Resources/             # Info.plist, app icon and its generator, en.lproj and fr.lproj
├── Tests/SnapixTests/     # Swift Testing suites for the logic that needs no screen
├── Sources/Snapix/
│   ├── main.swift, AppDelegate.swift   # Entry point, menu bar, URL scheme
│   ├── Capture, ScrollCapture, SelectionOverlay, ElementPicker, WindowBackground, PreviewPanel
│   ├── Recorder, RecordingReview, RecordingOverlays, CameraBubble, InputDevices, GIFMaker
│   ├── EditorWindow, EditorChrome, ToolGlyph, CanvasView, OptionsPanel, BackdropPanel, Sidebar
│   ├── Model, ToolStyle, StylePreset, BackdropPreset, BackdropFolder, CropGeometry, HighlightSnap
│   ├── Watermark, Renderer, Exporter, ImageDrag, ImageTransform   # Drawing and output
│   ├── OCR, RemoteOCR, Redaction, Cutout, ColorTools, ColorStats, ColorPanel
│   ├── History, Library, Combine, PinWindow, HomeWindow, RecentStrip, QuickActions
│   ├── S3, TomlConfig, DiagnosticLog, ProblemReport, UpdateCheck   # Upload, config file, logs, updates
│   ├── Toast, Feedback, ShortcutSheet, Onboarding                  # Feedback, shutter sound, cheat sheet, welcome tour
│   ├── Settings, Preferences, HotKey, L10n, DesignSystem           # Preferences, shortcuts, localisation, design tokens
│   ├── MCP, Concurrency                                            # MCP server (--mcp), main-thread hop for background work
│   └── SelfTest, DevChecks                                         # Behind --selftest and --check
├── scripts/               # CI, translations and MCP checks, release tool and its tests, live checks
├── packaging/homebrew/    # Cask template for the Homebrew tap
├── docs/                  # Features, releasing guide, icon
└── .github/workflows/     # CI, release preparation and release
```

</details>

## 🌐 What leaves your Mac

Nothing is sent to the author, there is no telemetry, and no feature needs an account. These are the only network calls:

| Feature | Sent to | What is sent |
| --- | --- | --- |
| Upload (optional, off until you configure it) | The HTTP endpoint or S3-compatible bucket **you** set up | The image you upload, with the header or signed request you configured. Nothing else. |
| *Custom server* text recognition (optional, off unless you switch the engine to it) | The server **you** set up | The captured image, and the key you saved. The built-in Vision engine stays local and is the fallback. |
| Update check (on once a day at launch, switch it off in **Settings › About**; and *Check for updates…*) | `api.github.com` | A request for the latest release of Snapix. Only the version number is asked for; nothing about you is sent. With **Download**, the release archive is fetched from `github.com`. |
| *Report a problem* | Your browser, on `github.com` | A prefilled issue you review before sending. |

Everything else (capture, annotation, Vision text recognition, background removal, the Library, colours) stays on the Mac. The MCP server speaks over standard input and output only, and starts actions through a local `snapix://` link.

## 💾 Local data

| What | Where |
| --- | --- |
| Settings and shortcuts | `UserDefaults` (bundle identifier `dev.labs.snapix`) |
| Library | `~/Library/Application Support/Snapix/History` (200 captures by default, configurable) |
| Diagnostic logs | `~/Library/Application Support/Snapix/Logs` |
| Settings file (optional) | `~/.config/snapix/config.toml` |
| Saved screenshots | `~/Pictures/Snapix` by default, configurable in Settings |

## 🗺️ Roadmap

Not done yet, or not verifiable without hardware or accounts:

- **Distribution**: notarised releases (they are signed ad hoc for now) and an in-place updater: today an update is downloaded and installed by hand.
- **MCP**: tools cannot return the picture itself, only start the action and list the files; an area or window still needs you at the screen.
- **Checks that need a screen**: recording, window capture, S3 and the custom OCR server are only covered by `scripts/live_checks.sh`, which needs Screen Recording and is not part of CI.
- **Languages**: English and French only.
- **Smaller ones**: cloud sync of the settings (it needs an iCloud entitlement, so a Developer ID).

## 🙌 Contributing

Issues and pull requests are welcome.

1. Fork the repository and create a branch.
2. Make your change; add a Swift Testing case in `Tests/SnapixTests` for pure logic, or extend the self-test in `Sources/Snapix/SelfTest.swift` for what needs drawing, and add French strings for new texts (`scripts/check_l10n.py` tells you which).
3. Run the checks:

   ```bash
   ./scripts/ci.sh
   ```

4. Commit using [Conventional Commits](https://www.conventionalcommits.org/): the type decides the version bump and the changelog entry ([`docs/RELEASING.md`](docs/RELEASING.md)), and CI checks it on pull requests.
5. Push the branch and open a pull request. Keep pull requests focused and describe user-facing behaviour changes.

See the [changelog](CHANGELOG.md) for what changed in each version.

## ©️ License

Snapix is released under the [MIT License](LICENSE).

Copyright © Thomas Jost.
