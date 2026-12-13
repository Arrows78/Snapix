# Features

The full list of what Snapix does. The [README](../README.md#-features) has the short version.

- [Capture](#-capture)
- [Editor](#-editor)
- [Library](#-library)
- [Analysis](#-analysis)
- [Output](#-output)
- [For AI apps](#-for-ai-apps)
- [Settings and behaviour](#-settings-and-behaviour)
- [Quality](#-quality)

## 📷 Capture

Menu-bar icon and global hotkeys, rebindable in **Settings › Shortcuts**.

### Screenshots

- **Area**: frozen screen, pixel loupe, live W×H.
- **Application**: click a window and every window of that app is captured together on a transparent background.
- **Window background**: a captured window can sit on the desktop picture or a plain colour instead of transparent corners.
- **Interface element**: hover a button, toolbar or panel and click to capture exactly its bounds. ↑ / ↓ move to the parent or child element. Needs the Accessibility permission.
- **Fullscreen**, **any window** (hover to pick), **active window**, **delayed** (3, 5, 10 or 15 s) and **repeat last area**.
- **Scrolling capture**: automatic down or up (synthetic scroll and frame stitching), or manual (scroll either way, press Done). It shows a live preview of the stitched result and has an adjustable speed and maximum height.
- **Live or frozen selection**: the screen is frozen while you select by default. Turn that off to keep videos running under the overlay.
- **Adjustable selection** (optional): handles, move by dragging or holding Space, arrow-key nudge, Return or double-click to capture.
- **Open an image** from the clipboard or a file.

### Screen recording

- **Sources**: select an area, a window or the whole screen.
- **Formats**: **MP4** or an animated **GIF**.
- **MP4 options**: system audio and microphone (with a choice of input), cursor on or off, elapsed time in the menu bar, frame rate (15, 30 or 60), quality and maximum resolution.
- **Controls**: a red frame and a small timer pill show what is recorded. Pause and resume from the pill, press the shortcut again or click Stop.
- **Camera bubble**: a draggable bubble with a choice of camera, circle or square, size, corner and mirroring.
- **Click rings**: clicks are highlighted with rings (colour, size, duration, count, opacity).
- **Keystrokes**: typed keys are shown in a pill whose size, position and display time you set. Rings and keystrokes end up in the video.
- **Countdown and review**: an optional countdown precedes the recording. A review window lets you trim it, change its speed (0.5×, 1×, 1.5×, 2× or 4×), mute it or save it as a GIF instead.
- **Result**: the file lands in your screenshots folder and on the clipboard.

### Capture options

- Include the mouse pointer and the window shadow.
- Separate file name templates for screenshots and recordings.
- HEIC output.
- Optionally hide desktop icons from screenshots and recordings.
- How dark the area outside a selection is, and the pixel magnifier (on or off, size, and zoom: low, medium or high).

## ✏️ Editor

### Tools

One key each:

| Key | Tool | Notes |
| --- | --- | --- |
| `V` | Select | Select, move and resize shapes |
| `A` | Arrow | 3 styles, curvable |
| `R` | Rectangle | Outline, filled, dashed or dotted |
| `O` | Oval | |
| `L` | Line | Solid, dashed or dotted |
| `P` | Freehand | |
| `E` | Pencil | |
| `T` | Text | Optional background |
| `H` | Highlighter | Snaps to the text line it covers |
| `B` | Blur / erase | Blur or erase, each optionally limited to the text in the box |
| `S` | Spotlight | |
| `C` | Counter | |
| `M` | Ruler | |
| `G` | Magnifier | |
| `I` | Image overlay | Lays a clipboard image over the screenshot |
| `X` | Crop | Return to apply, with Uncrop |

### Working with annotations

- **Editing**: select, move and resize shapes, Delete, arrow-key nudge, Shift to constrain, unlimited undo / redo, zoom and pinch, colour under the cursor.
- **Layers sidebar** (More menu › Toggle Sidebar): lists every annotation with select, reorder and delete.
- **Snapping**: edge snapping for boxes and crop (hold ⌥ to bypass), and *Snap to Similar Region* (right-click a shape).
- **Style memory**: colour, thickness and options come back the next time you pick a tool.
- **Style presets** (More menu): four built-in looks plus your own, saved by name. Applying one restyles the selected shape too.
- **Default tool**: the tool the editor opens with, or the last one used.
- **Default zoom**: fit to the window, actual size or a fixed percentage when the editor opens.
- **Units**: click the size read-out to switch between pixels and points.
- **Keep on top**: any editor window can be kept on top.
- **Close confirmation**: asked before closing an edited image.

### Backdrop

Toggle it with `K`.

- Padding, inner and outer radius, shadow, gradient or solid, angle.
- 16 colour presets and eight built-in wallpapers.
- Optional window title bar.
- Aspect ratio (Auto, 1:1, 4:3, 3:2, 16:9, 2:1, 9:16).
- Randomize, and *Auto-balance*, which picks a well-proportioned backdrop.
- Background patterns (dots, grid, lines), a soft glow and adhesive tape on the corners.
- Up to 20 named styles of your own. One of them can be applied to every new screenshot.
- Point the backdrop at a folder of your own pictures.

### Image

- Resize, rotate and flip.
- Trim uniform borders.
- Crop (Return to apply) with Uncrop.
- *Add Empty Space* around the image.
- Merge annotations into the image.
- *Add Capture*: take another area capture and join it below or to the right of the open image.
- **Image overlay**: drag to align, and a slider sets the opacity. *Save Two-Frame GIF* turns the before / after into a looping GIF.
- Print, and drag the result out of the editor into other apps.
- **Watermark**: an optional text stamp (position, size, opacity) added to everything that leaves the app.

### Privacy and cut-outs

- **Hide sensitive data** (More menu): finds emails, card numbers, IBANs, phone numbers, API tokens and IP addresses with on-device OCR and pixelates each one.
- **Remove background**: isolates the main subject on a transparent background, on-device, in the editor or straight from a capture. Combine it with the backdrop.

## 🗂️ Library

- Screenshots *and* recordings (MP4, GIF) in one window, with All / Screenshots / Videos / GIFs filters and a default filter.
- Every capture is kept: the last 200 by default (50, 100, 200, 500 or no limit), optionally deleted after 7, 30 or 90 days.
- **Search**: type words to find screenshots by the text they contain. The text is read on your Mac in the background and cached next to the images.
- **Folder indexing** (optional): the Library also lists the pictures and videos in your screenshots folder. Deleting one of those moves it to the Trash.
- **Selection**: click thumbnails to select them, then reopen, copy, pin, delete, or combine them vertically or horizontally into one image with an adjustable gap.
- **Recordings**: open, copy as a file, reveal or move to the Trash from the context menu.
- *Open in Default App* sends any item, or the edited image, to Preview or whatever macOS associates.
- The menu bar has a *Recent Captures* submenu with thumbnails (open, copy, pin, reveal).

## 🔎 Analysis

- **OCR and QR / barcodes** (Vision), from a dragged area or the editor, with an optional *remove line breaks* and an offer to open links found in the text.
- **Custom OCR server** (optional): send the image to a server of your choice that speaks the common chat-completions format with image input (address, model, prompt, key, connection test). QR codes are always read locally, and the built-in engine is the fallback.
- **Colour picker**: HEX, RGB, CSS, HSL, Swift, C#, Android and UIKit output, in a card that lists every format and keeps the recent colours.
- **Colour statistics** (More menu): average, darkest and lightest colour and a dominant palette of the selection, each one click to copy.
- **Contrast checker**: WCAG ratio and APCA Lc. Pick two colours, or analyse a region in the editor.

## 📤 Output

### Saving and sharing

- **Copy**, **save** (PNG, JPEG, or automatic by content), **save as** (PNG, JPEG, HEIC, PDF) and **share** (system share sheet).
- Downscale Retina and a file name template.
- **Upload** to your own HTTP endpoint or to S3-compatible storage (Amazon, Cloudflare R2, Backblaze, MinIO): signed requests, secret key in the Keychain, connection test, presigned or public links and a list of past uploads.
- **Pin to screen**: drag, scroll to resize, ⌥-scroll for opacity, double-click to edit, right-click menu.
- **After-capture actions**, and Esc to copy or save.

### Quick Access

The floating preview that appears after a capture.

- **Placement**: four corners or top / bottom centre, three sizes, slide or fade animation.
- **Swipe**: a two-finger swipe left or right runs an action of your choice (dismiss, copy, save, edit, pin…).
- **Buttons**: pick which ones a card shows in Settings. The *More* menu has save as, share, copy as file, upload, hide sensitive data and delete.
- **Keys** while hovered: ⌘C, ⌘S, ⌘E, ⌘P, Delete, Esc.
- **Recordings** get their own card (play, copy file, reveal, share, trash).
- **Sounds**: optional sound effects.
- **Recall**: `⇧⌘6` brings back your last four captures as a persistent stack or, if you prefer, a scrollable strip of the 16 latest screenshots and recordings along the bottom of the screen.

## 🤖 For AI apps

- **MCP server**: `Snapix --mcp` speaks the Model Context Protocol over stdio (JSON-RPC 2.0: `initialize`, `tools/list`, `tools/call`), with no dependency. `Snapix --mcp-config` prints the block to paste into an AI app's MCP settings.
- **Tools**: `capture_screen` (area, fullscreen, window, active window, application, interface element, delayed, repeat), `scrolling_capture` (down, up, manual), `record_screen` (area, fullscreen, window, GIF; a second call stops it), `recognize_text`, `remove_background`, `pick_color`, `check_contrast`, `edit_clipboard_image`, `edit_last_capture`, `show_quick_access`, `open_library`, `show_shortcuts`, `open_settings`, `show_window` and `recent_captures`.
- **Same actions as the URL scheme**: each tool builds a `snapix://` link (with `?then=copy,save,edit,pin,preview` for captures) and hands it to macOS, which delivers it to the running Snapix or launches it.
- **You stay in control**: the tools follow the **URL scheme** switch in Settings; a capture still needs you at the screen (drag an area, allow Screen Recording). A tool returns when the action starts, not when it ends, so choose the result with `then` and read the file with `recent_captures`.
- **Checked for real**: `Tests/SnapixTests/MCPTests.swift` covers the protocol and the links, and `scripts/check_mcp.py` runs a JSON-RPC exchange against the built binary.

## ⚙️ Settings and behaviour

- **Languages**: English and French, chosen in Settings (independent of macOS, or following it).
- **Appearance**: follow the system, or force a light or dark theme for the home window, Settings and panels. The editor stays dark, like most image tools. Shortcuts read ⌘ before ⇧ and show each key on its own cap.
- **Startup and menu bar**: launch at login, optional menu bar icon, optional shutter sound, first-run welcome tour (permissions and shortcuts).
- **Shortcuts cheat sheet**: every shortcut in one floating sheet.
- **config.toml**: your settings as a readable file at `~/.config/snapix/config.toml` (write, edit, apply, or apply at launch). Secrets are never written to it.
- **Settings backup**: export or import preferences (never the upload credential) from **Settings › Backup**.
- **URL scheme**: a switch for `snapix://` links; the MCP server goes through it too.
- **Library storage**: size limit and storage tools.
- **Clipboard**: choose what happens to a picture found in the clipboard when the home window opens (ignore, ask or open).
- **Editor and Quick Access**: close the editor after dragging the image out, and hide a Quick Access card while its editor is open.
- **Recording overlays**: click ring colour, size and duration.
- **Confirmations**: an on-screen bubble, a system notification or both.
- **Diagnostics**: one small local log file per day (kept 3, 7 or 30 days) and a *Report a problem* button that opens a prefilled GitHub issue.
- **Updates**: a manual *Check for updates* that can download the new release into your Downloads folder (installing stays manual). Stable or beta channel. Snapix also checks once a day at launch (on by default, switch it off in Settings); only the version number is asked for and nothing about you is sent.

## 🧪 Quality

- **Swift 6**: the package uses the Swift 6 language mode with strict concurrency; types are main-actor isolated by default, and pure logic and background work are marked `nonisolated`.
- **Tests**: `swift test` runs the Swift Testing suites (`Tests/SnapixTests`); `Snapix --selftest <dir>` keeps the checks that draw, stitch and encode images. `./scripts/ci.sh` runs both, plus the translations check (`scripts/check_l10n.py`), the MCP check and the release files check.
- **Translations**: `fr.lproj` and `en.lproj` hold the same keys and placeholders, and every text in the code has an entry.
- **Design tokens**: `DesignSystem.swift` names the radii, type sizes, spacing (4 pt grid) and secondary colours of the SwiftUI views.
