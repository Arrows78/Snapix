import Foundation
import Testing
@testable import Snapix

@Suite("MCP server")
struct MCPTests {
    private func request(_ method: String, id: Int? = 1, params: [String: Any]? = nil) -> [String: Any] {
        var r: [String: Any] = ["jsonrpc": "2.0", "method": method]
        if let id { r["id"] = id }
        if let params { r["params"] = params }
        return r
    }

    private func result(_ response: [String: Any]?) -> [String: Any] { response?["result"] as? [String: Any] ?? [:] }

    @Test func initializeEchoesTheProtocolVersionAndNamesTheServer() {
        let r = result(MCPServer.handle(request("initialize", params: ["protocolVersion": "2025-03-26"])))
        #expect(r["protocolVersion"] as? String == "2025-03-26")
        #expect((r["serverInfo"] as? [String: Any])?["name"] as? String == "snapix")
        #expect((r["capabilities"] as? [String: Any])?["tools"] != nil)
    }

    @Test func notificationsGetNoAnswer() {
        #expect(MCPServer.handle(request("notifications/initialized", id: nil)) == nil)
    }

    @Test func unknownMethodIsAnError() {
        let r = MCPServer.handle(request("nope"))
        #expect((r?["error"] as? [String: Any])?["code"] as? Int == -32601)
    }

    @Test func everyToolIsDescribed() {
        let tools = result(MCPServer.handle(request("tools/list")))["tools"] as? [[String: Any]] ?? []
        #expect(tools.count == MCPServer.tools.count)
        let names = tools.compactMap { $0["name"] as? String }
        #expect(Set(names).count == names.count)
        for t in tools {
            #expect((t["description"] as? String)?.isEmpty == false)
            #expect((t["inputSchema"] as? [String: Any])?["type"] as? String == "object")
        }
    }

    @Test func captureBuildsTheSameLinkAsTheURLScheme() {
        let l = MCPServer.link(for: "capture_screen", ["mode": "area", "then": ["copy", "pin"]])
        #expect(l.url?.absoluteString == "snapix://area?then=copy,pin")
        #expect(MCPServer.link(for: "capture_screen", ["mode": "active-window"]).url?.absoluteString == "snapix://active-window")
        #expect(MCPServer.link(for: "scrolling_capture", ["mode": "up"]).url?.absoluteString == "snapix://scrolling-up")
        #expect(MCPServer.link(for: "record_screen", ["mode": "fullscreen"]).url?.absoluteString == "snapix://record-fullscreen")
        #expect(MCPServer.link(for: "recognize_text", [:]).url?.absoluteString == "snapix://ocr")
        #expect(MCPServer.link(for: "pick_color", [:]).url?.absoluteString == "snapix://pick-color")
        #expect(MCPServer.link(for: "open_library", [:]).url?.absoluteString == "snapix://library")
    }

    @Test func badArgumentsAreRefusedBeforeAnythingIsOpened() {
        #expect(MCPServer.link(for: "capture_screen", ["mode": "sideways"]).error?.contains("mode must be one of") == true)
        #expect(MCPServer.link(for: "capture_screen", [:]).url == nil)
        #expect(MCPServer.link(for: "capture_screen", ["mode": "area", "then": ["upload"]]).error?.contains("Unknown `then`") == true)
        #expect(MCPServer.link(for: "format_disk", [:]).error == "Unknown tool")
    }

    @Test func everyRoutedToolMatchesALinkTheAppAccepts() {
        // The actions the app's URL handler knows (AppDelegate.handle(url:)).
        let known: Set<String> = ["area", "fullscreen", "window", "active-window", "delayed", "repeat", "scrolling", "scrolling-up", "scrolling-manual", "ocr", "cutout",
                                  "quick-access", "element", "application", "record", "record-gif", "record-fullscreen", "record-window", "pick-color", "contrast",
                                  "clipboard", "library", "last-capture", "shortcuts", "preferences", "home"]
        let modes = ["", "area", "fullscreen", "window", "active-window", "application", "element", "delayed", "repeat", "down", "up", "manual", "gif"]
        for t in MCPServer.tools {
            let name = t["name"] as! String
            guard name != "recent_captures" else { continue }
            let hits = modes.compactMap { MCPServer.link(for: name, ["mode": $0]).url?.host }
            #expect(!hits.isEmpty, "\(name) builds no link")
            for h in hits { #expect(known.contains(h), "\(name) opens snapix://\(h), which the app does not handle") }
        }
    }

    @Test func toolCallOpensTheLinkAndReportsIt() {
        var opened: [URL] = []
        let response = MCPServer.handle(request("tools/call", params: ["name": "capture_screen", "arguments": ["mode": "fullscreen"]])) { url in
            opened.append(url)
            return (true, "ok")
        }
        let r = result(response)
        #expect(opened.map(\.absoluteString) == ["snapix://fullscreen"])
        #expect(r["isError"] as? Bool == false)
        #expect(((r["content"] as? [[String: Any]])?.first)?["text"] as? String == "ok")
    }

    @Test func aFailedOpenIsReportedAsAToolError() {
        let response = MCPServer.handle(request("tools/call", params: ["name": "open_library", "arguments": [String: Any]()])) { _ in (false, "not reachable") }
        #expect(result(response)["isError"] as? Bool == true)
    }

    @Test func unknownToolIsAnInvalidParamsError() {
        let r = MCPServer.handle(request("tools/call", params: ["name": "rm_rf", "arguments": [String: Any]()]))
        #expect((r?["error"] as? [String: Any])?["code"] as? Int == -32602)
    }

    @Test func recentCapturesListsNewestFirstAndSkipsOtherFiles() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("snapix-mcp-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        for name in ["20260101-100000-000@2x.png", "20260103-100000-000@2x.png", "20260102-100000-000@2x.png", "notes.txt"] {
            try Data().write(to: dir.appendingPathComponent(name))
        }
        let out = MCPServer.recentCaptures(limit: 2, folder: dir)
        #expect(out.ok)
        #expect(out.text.split(separator: "\n").map { URL(fileURLWithPath: String($0)).lastPathComponent } == ["20260103-100000-000@2x.png", "20260102-100000-000@2x.png"])
        #expect(MCPServer.recentCaptures(limit: 5, folder: dir.appendingPathComponent("missing")).text == "No capture in the Library yet")
    }

    @Test func theConfigurationBlockStartsTheBinaryWithTheMcpFlag() throws {
        let json = MCPServer.configuration(executable: "/Applications/Snapix.app/Contents/MacOS/Snapix")
        let obj = try #require(JSONSerialization.jsonObject(with: Data(json.utf8)) as? [String: Any])
        let server = ((obj["mcpServers"] as? [String: Any])?["snapix"]) as? [String: Any]
        #expect(server?["command"] as? String == "/Applications/Snapix.app/Contents/MacOS/Snapix")
        #expect(server?["args"] as? [String] == ["--mcp"])
    }
}
