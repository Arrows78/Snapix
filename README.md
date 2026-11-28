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

</div>

**Snapix** captures your screen, lets you annotate and polish the result, and reads the text out of it. It lives in the menu bar and answers to global hotkeys: area, window, fullscreen and scrolling captures, an editor with arrows, blur, spotlight, counters and a backdrop, OCR and QR codes, a colour picker and a contrast checker, pinned screenshots and a library of everything you captured.

> [!NOTE]
> Snapix runs entirely on your Mac: no account, no analytics. The only network calls are the optional upload to an HTTP endpoint or S3 bucket **you** configure, the optional *Custom server* text recognition (it receives the captured image, only if you switch the engine to it) and the *Check for Updates* button, which asks GitHub for the latest release when you click it.

## ✨ Features

### 📷 Capture

Menu-bar icon and global hotkeys, rebindable in **Preferences › Shortcuts**.

- **Area**: frozen screen, pixel loupe, live W×H.
- **Application**: click a window and every window of that app is captured together on a transparent background.
- **Window background**: a captured window can sit on the desktop picture or a plain colour instead of transparent corners.
- **Interface element**: hover a button, toolbar or panel and click to capture exactly its bounds (↑ / ↓ move to the parent or child element; needs the Accessibility permission).
- **Fullscreen**, **any window** (hover to pick), **active window**, **delayed (3–15 s)**, **repeat last area**.
- **Scrolling capture**: automatic down or up (synthetic scroll and frame stitching), or manual (scroll either way, press Done), with a live preview of the stitched result, an adjustable speed and maximum height.
- **Live or frozen selection**: the screen is frozen while you select by default; turn that off to keep videos running under the overlay.
- **Adjustable selection** (optional): handles, move by dragging or holding Space, arrow-key nudge, Return or double-click to capture.
- **Screen recording**: select an area, a window or the whole screen and record it to **MP4** (system audio and microphone optional with a choice of input, elapsed time in the menu bar, cursor on or off, frame rate, quality and maximum resolution) or an animated **GIF**. A red frame and a small timer pill show what is recorded; pause and resume from the pill, press the shortcut again or click Stop. A draggable camera bubble (choice of camera, circle or square, size, corner, mirror) can be added, clicks can be highlighted with rings (colour, size, duration, count, opacity) and typed keys shown in a pill whose size, position and display time you set (both end up in the video). An optional countdown precedes the recording and a review window lets you trim it, change its speed (0.5× to 4×), mute it or save it as a GIF instead. The file lands in your screenshots folder and on the clipboard.
- **Capture options**: include the mouse pointer and the window shadow, separate file name templates for screenshots and recordings, HEIC output, and recording frame rate (15/30/60), quality and maximum resolution.
- **Open an image** from the clipboard or a file.

### ✏️ Editor

- **Remember each tool's style**: colour, thickness and options come back the next time you pick a tool.
- **Default zoom**: fit to the window, actual size or a fixed percentage when the editor opens.
- **Default tool**: pick the tool the editor opens with, or let it remember the last one.
- **Tools**, one key each: select `V`, arrow `A` (3 styles, curvable), rectangle `R` (outline, filled, dashed or dotted), oval `O`, line `L` (solid, dashed or dotted), freehand `P`, pencil `E`, text `T` (optional background), highlighter `H`, blur / erase `B` (blur or erase, each optionally limited to the text in the box), spotlight `S`, counter `C`, ruler `M`, magnifier `G`, image overlay `I`, crop `X`.
- **Editing**: select, move and resize shapes, Delete, arrow-key nudge, Shift to constrain, unlimited undo / redo, zoom and pinch, colour under the cursor.
- **Style presets** (More menu): four built-in looks plus your own, saved by name; applying one restyles the selected shape too.
- **Backdrop** (`K`): padding, inner and outer radius, shadow, gradient or solid, angle, 16 presets, optional window title bar, aspect ratio (1:1, 4:3, 16:9, 9:16…), randomize, and up to 20 named styles of your own.
- **Snapping**: edge snapping for boxes and crop (hold ⌥ to bypass), and *Snap to Similar Region* (right-click a shape).
- **Image**: resize, rotate and flip, trim uniform borders, crop (Return to apply) with Uncrop, merge annotations into the image, print, drag the result out of the editor into other apps.
- **More editing**: *Add Empty Space* around the image, adhesive tape on the corners, eight built-in wallpapers, a soft glow, background patterns (dots, grid, lines) and a confirmation before closing an edited image.
- **Sidebar and units**: a layers sidebar (More menu › Toggle Sidebar) lists every annotation with select, reorder and delete; click the size read-out to switch between pixels and points; point the backdrop at a folder of your own pictures.
- **Smart helpers**: highlights snap to the text line they cover, *Auto-balance* picks a well-proportioned backdrop, one of your saved backdrop styles can be applied to every new screenshot, and any editor window can be kept on top.
- **Watermark**: an optional text stamp (position, size, opacity) added to everything that leaves the app.
- **Image overlay**: lay a clipboard image over the screenshot, drag to align, a slider sets the opacity; *Save Two-Frame GIF* turns the before / after into a looping GIF.
- **Add Capture**: take another area capture and join it below or to the right of the open image.
- **Hide sensitive data** (More menu): finds emails, card numbers, IBANs, phone numbers, API tokens and IP addresses with on-device OCR and pixelates each one.
- **Remove background**: isolates the main subject on a transparent background (on-device), in the editor or straight from a capture; combine it with the backdrop.
- **Library**: screenshots *and* recordings (MP4, GIF) in one window with All / Screenshots / Videos / GIFs filters and a default filter; recordings open, copy as a file, reveal or go to the Trash from the context menu.
- **Folder indexing**: the Library also lists the pictures and videos in your screenshots folder (optional); deleting one of those moves it to the Trash. *Open in Default App* sends any item, or the edited image, to Preview or whatever macOS associates.
- **Library search**: type words to find screenshots by the text they contain (read on your Mac in the background, cached next to the images).
- **Library**: every capture is kept (last 200, optionally deleted after 7, 30 or 90 days). Click thumbnails to select them, then reopen, copy, pin, delete, or combine them vertically or horizontally into one image, with an adjustable gap.

### 🔎 Analysis

- **OCR and QR / barcodes** (Vision) from a dragged area or the editor, with an optional *remove line breaks* and an offer to open links found in the text.
- **Custom OCR server** (optional): send the image to a server of your choice that speaks the common chat-completions format with image input (address, model, prompt, key, connection test). QR codes are always read locally and the built-in engine is the fallback.
- **Colour picker**: HEX, RGB, CSS, HSL, Swift, C#, Android and UIKit output, in a card that lists every format and keeps the recent colours.
- **Color statistics** (More menu): average, darkest and lightest colour and a dominant palette of the selection, each one click to copy.
- **Contrast checker**: WCAG ratio and APCA Lc. Pick two colours, or analyse a region in the editor.

### 📤 Output

- **Copy**, **save** (PNG, JPEG, or automatic by content), **save as** (PNG, JPEG, HEIC, PDF), **share** (system share sheet), downscale Retina, filename template, **upload** to your own HTTP endpoint or to S3-compatible storage (Amazon, Cloudflare R2, Backblaze, MinIO: signed requests, secret key in the Keychain, connection test, presigned or public links, list of past uploads).
- **Quick Access**: the floating preview after a capture now sits in the place you choose (4 corners or top/bottom centre, 3 sizes, slide or fade) and runs an action of your choice on a two-finger swipe left or right (dismiss, copy, save, edit, pin…); finished recordings get their own card (play, copy file, reveal, share, trash), and optional sound effects, has a *More* menu (save as, share, copy as file, upload, hide sensitive data, delete) and answers to keys while hovered (⌘C, ⌘S, ⌘E, ⌘P, Delete, Esc). `⇧⌘6` brings back your last four captures as a persistent stack, or (your choice) a scrollable strip of the 16 latest screenshots and recordings along the bottom of the screen. Pick which buttons a card shows in Preferences.
- **Pin to screen**: drag, scroll to resize, ⌥-scroll for opacity, double-click to edit, right-click menu.
- **Menu bar**: a *Recent Captures* submenu with thumbnails (open, copy, pin, reveal).
- **Capture options**: optionally hide desktop icons from screenshots and recordings.
- **After-capture actions**, Esc to copy or save, launch at login, optional shutter sound.
- **First-run welcome tour** (permissions and shortcuts) and a manual *Check for Updates* that can download the new release into your Downloads folder (installing stays manual).
- **Preferences**: app language (English or French, independent of macOS), optional menu bar icon, Library size limit and storage tools, and a switch for `snapix://` links.
- **Overlay and ring tuning**: how dark the area outside a selection is, the pixel magnifier (on/off, size) and the click ring colour, size and duration.
- **Diagnostics and updates**: confirmations as an on-screen bubble, a system notification or both; one small local log file per day (kept 3, 7 or 30 days) and a *Report a problem* button that opens a prefilled GitHub issue; stable or beta update channel with an optional once-a-day check at launch.
- **Behaviours**: magnifier zoom (low, medium, high), close the editor after dragging the image out, hide a Quick Access card while its editor is open, and choose what happens to a picture found in the clipboard when the home window opens (ignore, ask or open).
- **config.toml**: your settings as a readable file at `~/.config/snapix/config.toml` (write, edit, apply, or apply at launch); secrets are never written to it.
- **Appearance**: follow the system, or force a light or dark theme for the home window, Preferences and panels (the editor stays dark, like most image tools). Shortcuts read ⌘ before ⇧ and show each key on its own cap.
- **Shortcuts cheat sheet** and **settings backup**: list every shortcut in one floating sheet; export or import preferences (never the upload credential) from **Preferences › Backup**.
- **Languages**: English and French, following macOS.

## ⌨️ Default shortcuts

| Shortcut | Action |
| --- | --- |
| `⇧⌘1` | Fullscreen screenshot |
| `⇧⌘2` | Area capture |
| `⇧⌘7` | Capture any window |
| `⇧⌘6` | Show Quick Access |
| `⇧⌘8` | Recognize text / QR code |
| `⇧⌘9` | Scrolling capture |
| `⇧⌘0` | Delayed screenshot |

The other actions (active window, repeat last area, scrolling upwards or manually, colour picker, contrast checker, open from clipboard, Library) have no default shortcut: assign one in **Preferences › Shortcuts**, or call them from the URL scheme below. Turn off the macOS screenshot shortcuts in **System Settings › Keyboard › Keyboard Shortcuts › Screenshots** if they clash.

### 🔗 URL scheme

`snapix://area`, `fullscreen`, `window`, `active-window`, `application`, `element`, `delayed`, `repeat`, `scrolling`, `scrolling-up`, `scrolling-manual`, `library`, `preferences`, `home`, `shortcuts`, `quick-access`, `ocr`, `cutout`, `record`, `record-fullscreen`, `record-window`, `record-gif`, `pick-color`, `contrast`, `clipboard`, with an optional `?then=copy,save,edit,pin`.

```bash
open "snapix://area?then=copy"
```

## 🔐 Permissions

| Permission | Used by | Why |
| --- | --- | --- |
| Screen Recording | Every capture | Read the pixels of the screen. |
| Accessibility | Automatic scrolling capture | Send the synthetic scroll events. |

## 🧱 Technology stack

| Area | Technologies |
| --- | --- |
| Language | Swift (Swift Package, no Xcode project) |
| User interface | AppKit (menu bar, panels, overlays, canvas), SwiftUI (preferences, options) |
| Capture | ScreenCaptureKit |
| Recognition | Vision (text, QR codes and barcodes) |
| Persistence | `UserDefaults` for settings, PNG files for the Library |
| Testing | Built-in non-interactive self-test (`--selftest`) |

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

On first launch, grant **Screen Recording** (and **Accessibility** for automatic scrolling capture) in System Settings.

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

| Command | Description |
| --- | --- |
| `./build.sh` | Builds `build/Snapix.app`. `SNAPIX_UNIVERSAL=1` builds for Apple Silicon and Intel. |
| `./install.sh` | Builds, installs into `/Applications` and relaunches. |
| `./scripts/ci.sh` | Runs the release tool tests, the release files check, the build and the self-test: the same checks as CI. |
| `build/Snapix.app/Contents/MacOS/Snapix --selftest <dir>` | Non-interactive checks (stitching, rendering, snapping, preview placement, curved arrows, contrast, formats, undo), writing sample images to `<dir>`. |
| `swift Resources/make_icon.swift <out.png>` | Renders the 1024 px app icon. |
| `scripts/render_cask.sh VERSION SHA256` | Prints the Homebrew cask of a release (used by the release workflow). |
| `python3 scripts/release.py prepare` | Next version, version bump and changelog from the commit messages ([`docs/RELEASING.md`](docs/RELEASING.md)). |

To publish a release (details in [`docs/RELEASING.md`](docs/RELEASING.md)):

1. `python3 scripts/release.py prepare` picks the next version from the commit messages (Conventional Commits), bumps `Resources/Info.plist` and rewrites `CHANGELOG.md`. Add `--dry-run` to preview it.
2. Commit it (`chore(release): X.Y.Z`) and push the matching tag: the [release workflow](.github/workflows/release.yml) builds a universal app and publishes it as a GitHub release (pre-release for `0.x`), with `docs/releases/<version>.md` as notes when that file exists.

## 📂 Project structure

```text
Snapix/
├── Package.swift          # Swift Package, one executable target
├── build.sh               # Builds and signs build/Snapix.app
├── install.sh             # Builds, installs into /Applications, relaunches
├── Resources/             # Info.plist, app icon and its generator, fr.lproj
├── Sources/Snapix/
│   ├── main.swift, AppDelegate.swift   # Entry point, menu bar, URL scheme
│   ├── Capture, ScrollCapture, Recorder, RecordingReview, SelectionOverlay, PreviewPanel
│   ├── EditorWindow, EditorChrome, ToolGlyph, CanvasView, OptionsPanel, BackdropPanel
│   ├── Model, StylePreset, BackdropPreset, CropGeometry, Watermark, Renderer, Exporter, ImageDrag, ImageTransform # Annotations, drawing, output
│   ├── OCR, Redaction, Cutout, ColorTools      # Vision, sensitive data, background removal, colour
│   ├── History, Library, Combine, PinWindow, HomeWindow # Library, stitching images, pins, home
│   ├── S3, TomlConfig, DiagnosticLog, ProblemReport, RecentStrip, QuickActions, ColorPanel, RemoteOCR,
│   ├── Toast, Feedback, ShortcutSheet, Onboarding, UpdateCheck          # Feedback, shutter sound, cheat sheet
│   ├── Settings, Preferences, HotKey, L10n     # Preferences, shortcuts, localisation
│   └── SelfTest.swift                          # Behind --selftest
├── scripts/               # CI, release tool and its tests
├── packaging/homebrew/    # Cask template for the Homebrew tap
├── docs/                  # Releasing guide, release notes
└── .github/workflows/     # CI and release
```

## 💾 Local data

| What | Where |
| --- | --- |
| Settings and shortcuts | `UserDefaults` (bundle identifier `com.labs.snapix`) |
| Library | `~/Library/Application Support/Snapix/History`, last 200 captures |
| Saved screenshots | `~/Pictures/Snapix` by default, configurable in Preferences |

## 🙌 Contributing

Issues and pull requests are welcome.

1. Fork the repository and create a branch.
2. Make your change; extend the self-test in `Sources/Snapix/SelfTest.swift` when it is testable without a screen.
3. Run the checks:

   ```bash
   ./scripts/ci.sh
   ```

4. Commit using [Conventional Commits](https://www.conventionalcommits.org/): the type decides the version bump and the changelog entry ([`docs/RELEASING.md`](docs/RELEASING.md)), and CI checks it on pull requests.
5. Push the branch and open a pull request. Keep pull requests focused and describe user-facing behaviour changes.

See the [changelog](CHANGELOG.md) for what changed in each version.
