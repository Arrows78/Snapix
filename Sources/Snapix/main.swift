import AppKit

// `Snapix --mcp`: the MCP server for AI apps, on stdin and stdout. It never starts the app.
if CommandLine.arguments.contains("--mcp") {
    exit(MCPServer.run())
}

// `Snapix --mcp-config`: the block to paste into an AI app's MCP settings.
if CommandLine.arguments.contains("--mcp-config") {
    print(MCPServer.configuration(executable: CommandLine.arguments[0].hasPrefix("/") ? CommandLine.arguments[0] : "/Applications/Snapix.app/Contents/MacOS/Snapix"))
    exit(0)
}

if let i = CommandLine.arguments.firstIndex(of: "--selftest") {
    let out = CommandLine.arguments.indices.contains(i + 1) ? CommandLine.arguments[i + 1] : NSTemporaryDirectory()
    exit(MainActor.assumeIsolated { SelfTest.run(outDir: out) })
}

if let i = CommandLine.arguments.firstIndex(of: "--check") {
    let rest = Array(CommandLine.arguments[(i + 1)...])
    exit(MainActor.assumeIsolated { DevChecks.run(rest) })
}

let app = NSApplication.shared
let delegate = MainActor.assumeIsolated { AppDelegate() }
app.delegate = delegate
app.run()
