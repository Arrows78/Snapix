import AppKit
import SwiftUI

extension Action {
    var symbol: String {
        switch self {
        case .area: return "viewfinder.rectangular"
        case .fullscreen: return "display"
        case .window: return "macwindow"
        case .activeWindow: return "macwindow.badge.plus"
        case .delayed: return "timer"
        case .repeatArea: return "arrow.counterclockwise"
        case .scrolling: return "arrow.down.to.line"
        case .scrollingUp: return "arrow.up.to.line"
        case .scrollingManual: return "hand.draw"
        case .ocr: return "text.viewfinder"
        case .quickAccess: return "square.stack"
        case .element: return "cursorarrow.rays"
        case .application: return "square.on.square.dashed"
        case .cutout: return "person.crop.circle.badge.minus"
        case .record: return "record.circle"
        case .recordGIF: return "photo.stack"
        case .recordFullscreen: return "display.and.arrow.down"
        case .recordWindow: return "macwindow.badge.plus"
        case .pickColor: return "eyedropper"
        case .contrast: return "circle.lefthalf.filled"
        case .clipboard: return "doc.on.clipboard"
        case .library: return "photo.on.rectangle"
        case .lastCapture: return "clock.arrow.circlepath"
        case .shortcuts: return "keyboard"
        }
    }

    var tint: Color {
        switch self {
        case .area, .fullscreen, .window, .activeWindow, .application, .element, .delayed, .repeatArea: return Color(nsColor: NSColor(hex: 0x5B8CFF))
        case .scrolling, .scrollingUp, .scrollingManual: return Color(nsColor: NSColor(hex: 0x9B6BFF))
        case .record, .recordGIF, .recordFullscreen, .recordWindow: return Color(nsColor: NSColor(hex: 0xFF5A52))
        default: return Color(nsColor: NSColor(hex: 0x2CB1BC))
        }
    }
}

private struct CaptureCard: View {
    let action: Action
    let run: () -> Void
    @State private var hover = false

    var body: some View {
        Button(action: run) {
            HStack(spacing: Design.Space.m) {
                Image(systemName: action.symbol)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
                    .background(RoundedRectangle(cornerRadius: 9).fill(action.tint.gradient))
                VStack(alignment: .leading, spacing: 3) {
                    Text(action.title).font(Design.titleStrong).foregroundStyle(Color.primary.opacity(0.92))
                        .lineLimit(2).minimumScaleFactor(0.85)
                    if let keys = action.combo?.keys {
                        HStack(spacing: Design.Space.xs) {
                            ForEach(Array(keys.enumerated()), id: \.offset) { _, k in
                                Text(k).font(.system(size: 13, weight: .semibold, design: .rounded)).foregroundStyle(Color.primary.opacity(0.85))
                                    .frame(minWidth: 22, minHeight: 22).padding(.horizontal, k.count > 1 ? 4 : 0)
                                    .background(RoundedRectangle(cornerRadius: Design.chipRadius).fill(Color.primary.opacity(0.10)))
                                    .overlay(RoundedRectangle(cornerRadius: Design.chipRadius).stroke(Color.primary.opacity(0.14)))
                            }
                        }
                    } else {
                        Text(L("No shortcut")).font(Design.label).foregroundStyle(Design.Ink.faint)
                    }
                }
                Spacer(minLength: 0)
            }
            .padding(10)
            .frame(maxWidth: .infinity, minHeight: 74, maxHeight: 74, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: Design.cardRadius).fill(Color.primary.opacity(hover ? 0.10 : 0.05)))
            .scaleEffect(hover ? 1.015 : 1)
            .shadow(color: action.tint.opacity(hover ? 0.28 : 0), radius: 10, y: 3)
            .animation(.easeOut(duration: 0.14), value: hover)
            .overlay(RoundedRectangle(cornerRadius: Design.cardRadius).stroke(Color.primary.opacity(hover ? 0.18 : 0.08)))
        }
        .buttonStyle(.plain)
        .focusEffectDisabled()
        .onHover { hover = $0 }
    }
}

private struct HomeView: View {
    let onAction: (Action) -> Void
    let onOpenImage: () -> Void
    let onPreferences: () -> Void
    @AppStorage("hideHome") private var hideHome = false

    private let columns = [GridItem(.adaptive(minimum: 230), spacing: 10)]

    private func section(_ title: LocalizedStringKey, _ actions: [Action]) -> some View {
        VStack(alignment: .leading, spacing: Design.Space.s) {
            Text(title).font(Design.labelStrong).foregroundStyle(Design.Ink.tertiary).textCase(.uppercase)
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(actions, id: \.self) { a in CaptureCard(action: a) { onAction(a) } }
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Design.Space.xl) {
            HStack(spacing: Design.Space.m) {
                Image(nsImage: NSApp.applicationIconImage).resizable().frame(width: 44, height: 44)
                VStack(alignment: .leading, spacing: Design.Space.hairline) {
                    Text("Snapix").font(Design.heading).foregroundStyle(.primary)
                    Text("Choose a capture type").font(Design.body).foregroundStyle(Color.primary.opacity(0.5))
                }
                Spacer()
                Button(action: onPreferences) { Image(systemName: "gearshape").font(.system(size: 14)) }
                    .buttonStyle(.plain).focusEffectDisabled().foregroundStyle(Design.Ink.strong).help(L("Settings…"))
            }
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    section("Capture", [.area, .fullscreen, .window, .activeWindow, .application, .element, .delayed, .repeatArea])
                    section("Scrolling", [.scrolling, .scrollingUp, .scrollingManual])
                    section("Recording", [.record, .recordFullscreen, .recordWindow, .recordGIF])
                    section("Tools", [.quickAccess, .ocr, .cutout, .pickColor, .contrast])
                }
                .padding(.vertical, Design.Space.hairline)
            }
            HStack(spacing: 10) {
                pill("photo.on.rectangle", L("Open Library")) { onAction(.library) }
                pill("doc.on.clipboard", L("Open From Clipboard")) { onAction(.clipboard) }
                pill("folder", L("Open Image…"), onOpenImage)
                pill("keyboard", L("Show Shortcuts")) { onAction(.shortcuts) }
                Spacer()
                Toggle("Show this window at launch", isOn: Binding(get: { !hideHome }, set: { hideHome = !$0 }))
                    .toggleStyle(.checkbox).font(Design.label).foregroundStyle(Design.Ink.secondary)
            }
        }
        .padding(.horizontal, Design.Space.xxl)
        .padding(.top, 38)
        .padding(.bottom, Design.Space.l)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color(nsColor: Theme.adaptiveWindow))
    }

    private func pill(_ symbol: String, _ title: String, _ run: @escaping () -> Void) -> some View {
        Button(action: run) {
            Label(title, systemImage: symbol).font(Design.bodyMedium).lineLimit(1).fixedSize()
                .padding(.horizontal, 10).padding(.vertical, 6)
                .background(RoundedRectangle(cornerRadius: Design.rowRadius).fill(Design.Fill.base))
        }
        .buttonStyle(.plain)
        .focusEffectDisabled()
        .foregroundStyle(Color.primary.opacity(0.85))
    }
}

/// Start screen listing every capture type with its shortcut; also the way in when the menu bar icon is hidden.
@MainActor
final class HomeWindow: NSObject, NSWindowDelegate {
    static let shared = HomeWindow()
    private var window: NSWindow?

    static func show() {
        shared.present()
        offerClipboardImage()
    }

    /// When the clipboard holds a picture, the "clipboardImage" preference decides: ignore it, ask, or open it straight away.
    nonisolated static func clipboardAction(setting: String, hasImage: Bool) -> String {
        guard hasImage else { return "none" }
        return ["ask", "load"].contains(setting) ? setting : "none"
    }

    private static func offerClipboardImage() {
        let hasImage = NSPasteboard.general.canReadObject(forClasses: [NSImage.self], options: nil)
        switch clipboardAction(setting: Pref.string("clipboardImage"), hasImage: hasImage) {
        case "load": DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { EditorWindowController.openFromClipboard() }
        case "ask":
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                let alert = NSAlert()
                alert.messageText = L("Open the image in your clipboard?")
                alert.informativeText = L("Snapix found a picture in the clipboard. Do you want to annotate it?")
                alert.addButton(withTitle: L("Open"))
                alert.addButton(withTitle: L("Not Now"))
                NSApp.activate(ignoringOtherApps: true)
                if alert.runModal() == .alertFirstButtonReturn { EditorWindowController.openFromClipboard() }
            }
        default: break
        }
    }
    static func hide() { shared.window?.orderOut(nil) }

    private func present() {
        if window == nil {
            let view = HomeView(
                onAction: { [weak self] a in self?.run(a) },
                onOpenImage: { [weak self] in self?.dismissThen { EditorWindowController.openFile() } },
                onPreferences: { PreferencesWindow.show() })
            let w = NSWindow(contentViewController: NSHostingController(rootView: view))
            w.styleMask = [.titled, .closable, .miniaturizable, .fullSizeContentView]
            w.titlebarAppearsTransparent = true
            w.titleVisibility = .hidden
            w.backgroundColor = Theme.adaptiveWindow
            w.isMovableByWindowBackground = true
            w.setContentSize(NSSize(width: 780, height: 640))
            w.contentMinSize = NSSize(width: 640, height: 480)
            w.isReleasedWhenClosed = false
            w.delegate = self
            w.center()
            window = w
        }
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)
        window?.makeKeyAndOrderFront(nil)
    }

    private func dismissThen(_ work: @escaping @MainActor () -> Void) {
        window?.orderOut(nil)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { MainActor.assumeIsolated { work() } }
    }

    private func run(_ action: Action) {
        switch action {
        case .library, .clipboard: (NSApp.delegate as? AppDelegate)?.perform(action)
        default: dismissThen { (NSApp.delegate as? AppDelegate)?.perform(action) } // keep the window out of the screenshot
        }
    }

    func windowWillClose(_ notification: Notification) {
        if !EditorWindowController.hasOpenEditors { NSApp.setActivationPolicy(AppDelegate.restingPolicy) }
    }
}
