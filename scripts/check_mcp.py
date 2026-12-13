#!/usr/bin/env python3
"""Talks to `Snapix --mcp` over stdio, like an AI app would, and checks the answers.

Usage: check_mcp.py [path to the Snapix binary]   (default: build/Snapix.app/Contents/MacOS/Snapix)
Runs with SNAPIX_MCP_DRY_RUN=1: tool calls report the snapix:// link they would open instead of opening it.
"""
import json
import os
import pathlib
import subprocess
import sys

root = pathlib.Path(__file__).resolve().parent.parent
binary = sys.argv[1] if len(sys.argv) > 1 else str(root / "build/Snapix.app/Contents/MacOS/Snapix")
env = dict(os.environ, SNAPIX_MCP_DRY_RUN="1")

requests = [
    {"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"protocolVersion": "2024-11-05", "capabilities": {}, "clientInfo": {"name": "check", "version": "0"}}},
    {"jsonrpc": "2.0", "method": "notifications/initialized"},
    {"jsonrpc": "2.0", "id": 2, "method": "tools/list"},
    {"jsonrpc": "2.0", "id": 3, "method": "tools/call", "params": {"name": "capture_screen", "arguments": {"mode": "area", "then": ["copy", "save"]}}},
    {"jsonrpc": "2.0", "id": 4, "method": "tools/call", "params": {"name": "record_screen", "arguments": {"mode": "gif"}}},
    {"jsonrpc": "2.0", "id": 5, "method": "tools/call", "params": {"name": "pick_color", "arguments": {}}},
    {"jsonrpc": "2.0", "id": 6, "method": "tools/call", "params": {"name": "capture_screen", "arguments": {"mode": "nonsense"}}},
    {"jsonrpc": "2.0", "id": 7, "method": "tools/call", "params": {"name": "capture_screen", "arguments": {"mode": "area", "then": ["upload"]}}},
    {"jsonrpc": "2.0", "id": 8, "method": "tools/call", "params": {"name": "no_such_tool", "arguments": {}}},
    {"jsonrpc": "2.0", "id": 9, "method": "tools/call", "params": {"name": "recent_captures", "arguments": {"limit": 3}}},
    {"jsonrpc": "2.0", "id": 10, "method": "no/such/method"},
    {"jsonrpc": "2.0", "id": 11, "method": "ping"},
]
proc = subprocess.run([binary, "--mcp"], input="".join(json.dumps(r) + "\n" for r in requests) + "this is not json\n",
                      capture_output=True, text=True, env=env, timeout=30)
errors = []


def check(cond, message):
    if not cond:
        errors.append(message)


lines = [l for l in proc.stdout.splitlines() if l.strip()]
parsed = []
for l in lines:
    try:
        parsed.append(json.loads(l))
    except ValueError:
        errors.append(f"stdout holds something that is not JSON: {l[:80]!r}")
by_id = {m.get("id"): m for m in parsed if "id" in m}

check(proc.returncode == 0, f"exit status {proc.returncode}")
check(len(parsed) == 12, f"expected 12 messages (11 requests with an id, 1 parse error), got {len(parsed)}")  # the notification gets none
init = by_id.get(1, {}).get("result", {})
check(init.get("serverInfo", {}).get("name") == "snapix" and "tools" in init.get("capabilities", {}), "initialize answer")
check(init.get("protocolVersion") == "2024-11-05", "protocolVersion is echoed")
tools = by_id.get(2, {}).get("result", {}).get("tools", [])
names = {t["name"] for t in tools}
for must in ("capture_screen", "scrolling_capture", "record_screen", "recognize_text", "pick_color", "open_library", "recent_captures"):
    check(must in names, f"tools/list lacks {must}")
check(all(t.get("description") and t.get("inputSchema", {}).get("type") == "object" for t in tools), "every tool has a description and an object schema")


def text(i):
    r = by_id.get(i, {}).get("result", {})
    return r.get("content", [{}])[0].get("text", ""), r.get("isError")


t, err = text(3)
check(t == "Would open snapix://area?then=copy,save" and err is False, f"capture_screen -> {t!r}")
t, err = text(4)
check(t == "Would open snapix://record-gif" and err is False, f"record_screen -> {t!r}")
t, err = text(5)
check(t == "Would open snapix://pick-color" and err is False, f"pick_color -> {t!r}")
t, err = text(6)
check(err is True and "mode must be one of" in t, f"bad mode -> {t!r}")
t, err = text(7)
check(err is True and "Unknown `then`" in t, f"bad then -> {t!r}")
check(by_id.get(8, {}).get("error", {}).get("code") == -32602, "unknown tool is a -32602 error")
t, err = text(9)
check(err is False and t, "recent_captures answers")
check(by_id.get(10, {}).get("error", {}).get("code") == -32601, "unknown method is a -32601 error")
check(by_id.get(11, {}).get("result") == {}, "ping")
check(any(m.get("error", {}).get("code") == -32700 for m in parsed), "invalid JSON gets a parse error")

for e in errors:
    print("mcp:", e)
print(f"mcp: {len(parsed)} messages, {len(tools)} tools, {len(errors)} problem(s)")
sys.exit(1 if errors else 0)
