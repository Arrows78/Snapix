import Foundation

/// A Model Context Protocol server on stdio (`Snapix --mcp`), for AI apps: JSON-RPC 2.0, one message per line, no dependency.
///
/// Every capture tool is a `snapix://` link (the same actions as the URL scheme, with `then=`), opened with `open`: macOS hands it to
/// the running Snapix, or launches it. A capture needs a person at the screen (pick an area, grant Screen Recording), so a tool
/// returns once the action is started, not when it ends; use `then` to say where the result goes, and `recent_captures` to find the files.
/// Nothing but protocol messages is ever written to stdout.
nonisolated enum MCPServer {
    static let protocolVersion = "2024-11-05"

    /// What a tool call hands back: text for the model, and whether it is an error.
    typealias Outcome = (ok: Bool, text: String)

    private static var thenProperty: [String: Any] { [
        "type": "array",
        "items": ["type": "string", "enum": ["copy", "save", "edit", "pin", "preview"]],
        "description": "What to do with the capture once it is taken: copy it, save it to the screenshots folder, open it in the editor, pin it on screen, or show the Quick Access preview. Omit to use the user's settings.",
    ] }

    static func tool(_ name: String, _ description: String, _ properties: [String: Any] = [:], required: [String] = []) -> [String: Any] {
        ["name": name, "description": description, "inputSchema": ["type": "object", "properties": properties, "required": required] as [String: Any]]
    }

    private static func choice(_ values: [String], _ description: String) -> [String: Any] {
        ["type": "string", "enum": values, "description": description]
    }

    /// A tool name and the URL-scheme action it starts. `modes` maps the `mode` argument to the action.
    private struct Route {
        let modes: [String: String]
        let acceptsThen: Bool
    }

    private static let routes: [String: Route] = [
        "capture_screen": Route(modes: ["area": "area", "fullscreen": "fullscreen", "window": "window", "active-window": "active-window",
                                        "application": "application", "element": "element", "delayed": "delayed", "repeat": "repeat"], acceptsThen: true),
        "scrolling_capture": Route(modes: ["down": "scrolling", "up": "scrolling-up", "manual": "scrolling-manual"], acceptsThen: true),
        "record_screen": Route(modes: ["area": "record", "fullscreen": "record-fullscreen", "window": "record-window", "gif": "record-gif"], acceptsThen: false),
        "recognize_text": Route(modes: ["": "ocr"], acceptsThen: false),
        "remove_background": Route(modes: ["": "cutout"], acceptsThen: false),
        "pick_color": Route(modes: ["": "pick-color"], acceptsThen: false),
        "check_contrast": Route(modes: ["": "contrast"], acceptsThen: false),
        "edit_clipboard_image": Route(modes: ["": "clipboard"], acceptsThen: false),
        "edit_last_capture": Route(modes: ["": "last-capture"], acceptsThen: false),
        "show_quick_access": Route(modes: ["": "quick-access"], acceptsThen: false),
        "open_library": Route(modes: ["": "library"], acceptsThen: false),
        "show_shortcuts": Route(modes: ["": "shortcuts"], acceptsThen: false),
        "open_settings": Route(modes: ["": "preferences"], acceptsThen: false),
        "show_window": Route(modes: ["": "home"], acceptsThen: false),
    ]

    static var tools: [[String: Any]] { [
        tool("capture_screen", "Take a screenshot with Snapix. `area` lets the person drag a rectangle, `window` lets them click one; the others need no input. Returns as soon as the capture starts.",
             ["mode": choice(["area", "fullscreen", "window", "active-window", "application", "element", "delayed", "repeat"],
                             "area: drag a rectangle. fullscreen: the whole screen. window: click a window. active-window: the frontmost window. application: every window of an app. element: one interface element by its bounds. delayed: fullscreen after a countdown. repeat: the last area again."),
              "then": thenProperty], required: ["mode"]),
        tool("scrolling_capture", "Capture a whole scrolling page or window as one tall image. Needs Accessibility for the automatic modes.",
             ["mode": choice(["down", "up", "manual"], "down or up: Snapix scrolls for you. manual: the person scrolls."), "then": thenProperty], required: ["mode"]),
        tool("record_screen", "Start a screen recording, or stop the one in progress (the same call toggles it). Saved as MP4, or GIF with `gif`.",
             ["mode": choice(["area", "fullscreen", "window", "gif"], "What to record.")], required: ["mode"]),
        tool("recognize_text", "Let the person drag an area, then read its text and QR codes (on-device) and copy the result."),
        tool("remove_background", "Isolate the main subject of a captured area on a transparent background (on-device)."),
        tool("pick_color", "Open the colour picker; the picked colour is copied in the format chosen in Snapix."),
        tool("check_contrast", "Pick a text colour and a background colour and report the WCAG ratio and the APCA contrast."),
        tool("edit_clipboard_image", "Open the image on the clipboard in the Snapix editor."),
        tool("edit_last_capture", "Reopen the latest capture in the editor."),
        tool("show_quick_access", "Show the strip of the latest captures."),
        tool("open_library", "Open the Library: every screenshot and recording, with text search."),
        tool("show_shortcuts", "Show the keyboard shortcut cheat sheet."),
        tool("open_settings", "Open Snapix Settings."),
        tool("show_window", "Show the Snapix home window."),
        tool("recent_captures", "List the files of the latest captures kept in the Library (newest first), so they can be read.",
             ["limit": ["type": "integer", "description": "How many, 1 to 50. Default 10."]]),
    ] }

    // MARK: Calls

    /// The `snapix://` link a tool call stands for, or the reason it cannot be built.
    static func link(for name: String, _ args: [String: Any]) -> (url: URL?, error: String?) {
        guard let route = routes[name] else { return (nil, "Unknown tool") }
        let mode = (args["mode"] as? String) ?? ""
        guard let action = route.modes[mode] else {
            return (nil, "mode must be one of: " + route.modes.keys.sorted().joined(separator: ", "))
        }
        var comps = URLComponents()
        comps.scheme = "snapix"
        comps.host = action
        if route.acceptsThen, let then = args["then"] as? [String], !then.isEmpty {
            let allowed = ["copy", "save", "edit", "pin", "preview"]
            if let bad = then.first(where: { !allowed.contains($0) }) { return (nil, "Unknown `then` value “\(bad)”. Use: " + allowed.joined(separator: ", ")) }
            comps.queryItems = [URLQueryItem(name: "then", value: then.joined(separator: ","))]
        }
        return (comps.url, nil)
    }

    /// Whether the user allows `snapix://` links (Settings › General); an agent goes through the same switch.
    static func linksAllowed() -> Bool {
        let value = CFPreferencesCopyAppValue("urlScheme" as CFString, "dev.labs.snapix" as CFString)
        return (value as? Bool) ?? true
    }

    /// Hands a link to macOS: the running Snapix receives it, or Snapix is launched. `SNAPIX_MCP_DRY_RUN=1` only reports it (used by the checks).
    static func open(_ url: URL) -> Outcome {
        if ProcessInfo.processInfo.environment["SNAPIX_MCP_DRY_RUN"] == "1" { return (true, "Would open \(url.absoluteString)") }
        guard linksAllowed() else { return (false, "Snapix links are switched off. Turn on “URL scheme” in Snapix Settings to let AI apps start captures.") }
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/open")
        p.arguments = [url.absoluteString]
        let err = Pipe()
        p.standardError = err
        p.standardOutput = FileHandle.nullDevice
        do { try p.run() } catch { return (false, "Could not run open: \(error.localizedDescription)") }
        p.waitUntilExit()
        guard p.terminationStatus == 0 else {
            let message = String(decoding: err.fileHandleForReading.readDataToEndOfFile(), as: UTF8.self).trimmingCharacters(in: .whitespacesAndNewlines)
            return (false, "Snapix could not be reached (is it installed in /Applications?). \(message)")
        }
        return (true, "Started \(url.absoluteString). Snapix may ask the person at the screen to pick something or to allow Screen Recording; the result goes where `then` (or the user's settings) says.")
    }

    static func recentCaptures(limit: Int, folder: URL = defaultHistoryFolder) -> Outcome {
        let keys: [URLResourceKey] = [.contentModificationDateKey]
        let files = ((try? FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: keys, options: [.skipsHiddenFiles])) ?? [])
            .filter { ["png", "jpg", "jpeg", "heic", "gif", "mp4", "mov"].contains($0.pathExtension.lowercased()) }
            .sorted { $0.lastPathComponent > $1.lastPathComponent }   // names start with the capture date
            .prefix(max(1, min(50, limit)))
        return (true, files.isEmpty ? "No capture in the Library yet" : files.map(\.path).joined(separator: "\n"))
    }

    static var defaultHistoryFolder: URL {
        FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("Snapix/History", isDirectory: true)
    }

    static func call(_ name: String, _ args: [String: Any], open: (URL) -> Outcome = MCPServer.open) -> Outcome {
        if name == "recent_captures" { return recentCaptures(limit: (args["limit"] as? Int) ?? 10) }
        let l = link(for: name, args)
        guard let url = l.url else { return (false, l.error ?? "Invalid arguments") }
        return open(url)
    }

    // MARK: Protocol

    /// The response for one request, nil for a notification (no `id`).
    static func handle(_ req: [String: Any], open: (URL) -> Outcome = MCPServer.open) -> [String: Any]? {
        guard let method = req["method"] as? String, let id = req["id"] else { return nil }
        func ok(_ r: [String: Any]) -> [String: Any] { ["jsonrpc": "2.0", "id": id, "result": r] }
        func fail(_ code: Int, _ message: String) -> [String: Any] { ["jsonrpc": "2.0", "id": id, "error": ["code": code, "message": message]] }
        switch method {
        case "initialize":
            let v = (req["params"] as? [String: Any])?["protocolVersion"] as? String ?? protocolVersion
            return ok(["protocolVersion": v, "capabilities": ["tools": [String: Any]()], "serverInfo": ["name": "snapix", "version": version]])
        case "ping": return ok([:])
        case "tools/list": return ok(["tools": tools])
        case "tools/call":
            let p = req["params"] as? [String: Any] ?? [:]
            guard let name = p["name"] as? String, tools.contains(where: { $0["name"] as? String == name }) else { return fail(-32602, "Unknown tool") }
            let r = call(name, p["arguments"] as? [String: Any] ?? [:], open: open)
            return ok(["content": [["type": "text", "text": r.text]], "isError": !r.ok])
        default: return fail(-32601, "Method not found")
        }
    }

    static var version: String { Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "dev" }

    /// Reads requests on stdin until it closes; returns the exit status.
    static func run() -> Int32 {
        while let line = readLine(strippingNewline: true) {
            guard !line.isEmpty else { continue }
            guard let obj = (try? JSONSerialization.jsonObject(with: Data(line.utf8))) as? [String: Any] else {
                emit(["jsonrpc": "2.0", "id": NSNull(), "error": ["code": -32700, "message": "Parse error"]])
                continue
            }
            if let response = handle(obj) { emit(response) }
        }
        return 0
    }

    private static func emit(_ response: [String: Any]) {
        guard let data = try? JSONSerialization.data(withJSONObject: response, options: [.sortedKeys]), let s = String(data: data, encoding: .utf8) else { return }
        print(s)
        fflush(stdout)
    }

    /// The configuration block an AI app needs to start this server.
    static func configuration(executable: String) -> String {
        let obj: [String: Any] = ["mcpServers": ["snapix": ["command": executable, "args": ["--mcp"]]]]
        let d = (try? JSONSerialization.data(withJSONObject: obj, options: [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes])) ?? Data()
        return String(decoding: d, as: UTF8.self)
    }
}
