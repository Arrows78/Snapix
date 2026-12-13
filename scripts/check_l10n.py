#!/usr/bin/env python3
"""Checks the translations of Snapix.

Fails when:
- fr.lproj and en.lproj do not hold the same keys, have a duplicate key or a line that does not parse;
- a key and its translation do not carry the same placeholders (%@, %d, %lld, %1$@...);
- a user-facing text in the code has no entry: the literals handed to L("...") and LF("..."), and the literals SwiftUI
  localises on its own (Text, Button, Label, Toggle, Section, Picker, TextField, Stepper, Slider, ColorPicker, help,
  accessibilityLabel and the Row/ToggleRow/Card/PermissionRow helpers of the settings, which take a LocalizedStringKey).

An interpolated SwiftUI literal ("\\(n) items") is matched against the key SwiftUI builds from it (%lld items, %@ items...).
"""
import pathlib
import re
import sys

root = pathlib.Path(__file__).resolve().parent.parent
errors = []

ENTRY = re.compile(r'^"((?:[^"\\]|\\.)*)"\s*=\s*"((?:[^"\\]|\\.)*)"\s*;\s*$')
PLACEHOLDER = re.compile(r'%(?:\d+\$)?[-+ #0]*\d*(?:\.\d+)?(?:lld|ld|d|u|f|@|s|c)')


def load(lang):
    path = root / f"Resources/{lang}.lproj/Localizable.strings"
    entries, seen = {}, set()
    for n, line in enumerate(path.read_text().splitlines(), 1):
        s = line.strip()
        if not s or s.startswith("/*") or s.startswith("//"):
            continue
        m = ENTRY.match(s)
        if not m:
            errors.append(f"{lang}.lproj line {n}: cannot parse")
            continue
        k, v = m.groups()
        if k in seen:
            errors.append(f"{lang}.lproj: duplicate key \"{k}\"")
        seen.add(k)
        entries[k] = v
    return entries


def placeholders(s):
    # %% is a literal percent sign. Normalise the integer widths so %d, %ld and %lld compare equal.
    kinds = [re.sub(r"^%(?:\d+\$)?[-+ #0]*\d*(?:\.\d+)?", "%", p).replace("lld", "d").replace("ld", "d") for p in PLACEHOLDER.findall(s.replace("%%", ""))]
    return sorted(kinds)


fr, en = load("fr"), load("en")
for k in sorted(set(en) - set(fr)):
    errors.append(f"fr.lproj has no entry for \"{k}\"")
for k in sorted(set(fr) - set(en)):
    errors.append(f"en.lproj has no entry for \"{k}\"")
for lang, entries in (("fr", fr), ("en", en)):
    for k, v in entries.items():
        if placeholders(k) != placeholders(v):
            errors.append(f"{lang}: placeholders of \"{k}\" differ from its translation \"{v}\"")
        if not v.strip():
            errors.append(f"{lang}: empty translation for \"{k}\"")

known = set(fr)


def norm(key):
    """A key with every placeholder replaced by %, to compare an interpolated literal with the key SwiftUI builds."""
    return PLACEHOLDER.sub("%", key.replace("%%", "\0")).replace("\0", "%%")


known_norm = {norm(k) for k in known}

# Literals that are not words to translate: symbols, units, code, brand names, file formats.
ignore = {"Snapix", "GitHub", "PNG", "JPEG", "HEIC", "PDF", "GIF", "MP4", "HEX", "RGB", "HSL", "CSS", "OCR", "S3", "URL", "WCAG", "APCA",
          "CMYK", "UIKit", "Swift", "C#", "Android", "AWS", "HTTP", "HTTPS",
          "English", "Français",   # each language is named in its own language
          "us-east-1", "screenshots"}   # placeholders showing a sample value

CALLS = r"(?:L|LF|Text|Button|Label|Toggle|Section|Picker|TextField|SecureField|Stepper|Slider|ColorPicker|Menu|GroupBox|help|accessibilityLabel|ToggleRow|Card|PermissionRow|slider|section)"
LABELLED = r"(?:title|subtitle|detail|help)"
start = re.compile(rf"(?<![\w.])(?:{CALLS})\(\s*\"|\b{LABELLED}:\s*\"|(?<=\.)(?:help|accessibilityLabel|navigationTitle)\(\s*\"")


def read_string(text, i):
    """Reads the Swift string literal whose opening quote is at text[i-1]; returns (raw, end) or None for multiline strings."""
    out, depth = [], 0
    j = i
    while j < len(text):
        c = text[j]
        if depth == 0:
            if c == "\\" and text[j + 1] == "(":
                depth = 1
                out.append("\\(")
                j += 2
                continue
            if c == "\\":
                out.append(text[j:j + 2])
                j += 2
                continue
            if c == '"':
                return "".join(out), j + 1
            if c == "\n":
                return None
            out.append(c)
        else:
            if c == "(":
                depth += 1
            elif c == ")":
                depth -= 1
                if depth == 0:
                    out.append(")")
                    j += 1
                    continue
            elif c == '"':   # a string inside an interpolation
                k = j + 1
                while k < len(text) and text[k] != '"':
                    k += 2 if text[k] == "\\" else 1
                out.append(text[j:k + 1])
                j = k + 1
                continue
            out.append(c)
        j += 1
    return None


def swiftui_key(raw):
    """The localisation key SwiftUI builds for an interpolated literal."""
    out, i = [], 0
    while i < len(raw):
        if raw.startswith("\\(", i):
            depth, j = 1, i + 2
            while j < len(raw) and depth:
                depth += (raw[j] == "(") - (raw[j] == ")")
                j += 1
            out.append("%@")
            i = j
        else:
            out.append(raw[i])
            i += 1
    return "".join(out)


used = set()
for f in sorted((root / "Sources/Snapix").glob("*.swift")):
    if f.name in ("SelfTest.swift", "DevChecks.swift"):
        continue
    text = f.read_text()
    for m in start.finditer(text):
        r = read_string(text, m.end())
        if r is None:
            continue
        raw = r[0]
        # A call on a non-literal (Text("a" + b)) is not a plain key.
        after = text[r[1]:r[1] + 3].lstrip()
        if after.startswith("+"):
            continue
        interpolated = "\\(" in raw
        key = swiftui_key(raw) if interpolated else raw
        call = m.group(0)
        is_l = call.startswith(("L(", "LF("))
        if interpolated and is_l:
            continue   # L("...\(x)") is a plain Swift interpolation: not a key; use LF
        if not re.search(r"[A-Za-z]{2}", re.sub(r"%[@dflu]+|\\.", "", key)) or key in ignore or key.startswith(("http://", "https://")):
            continue   # symbols, numbers, units
        line = text.count("\n", 0, m.start()) + 1
        used.add(key)
        if (norm(key) if interpolated else key) not in (known_norm if interpolated else known):
            errors.append(f"{f.name}:{line}: no translation for \"{key}\"")

for e in errors:
    print("l10n:", e)
print(f"l10n: {len(fr)} French and {len(en)} English strings, {len(used)} literals checked, {len(errors)} problem(s)")
sys.exit(1 if errors else 0)
