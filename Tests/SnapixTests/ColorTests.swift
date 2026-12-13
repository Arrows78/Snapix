import AppKit
import Testing
@testable import Snapix

@MainActor
@Suite("Colour tools")
struct ColorTests {
    private func solid(_ hex: UInt32, width: Int = 8, height: Int = 8) throws -> CGImage {
        let ctx = try #require(CGContext(data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0, space: Renderer.sRGB,
                                         bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue))
        ctx.setFillColor(NSColor(hex: hex).cgColor)
        ctx.fill(CGRect(x: 0, y: 0, width: width, height: height))
        return try #require(ctx.makeImage())
    }

    @Test func hexRoundTrip() {
        for hex: UInt32 in [0x000000, 0xFFFFFF, 0xFF3B30, 0x34C759, 0x123456] {
            #expect(NSColor(hex: hex).hexValue == hex)
        }
    }

    @Test func formats() {
        let orange = NSColor(hex: 0xFFC200)
        #expect(ColorFormat.hex.string(for: orange) == "#FFC200")
        #expect(ColorFormat.hexNoHash.string(for: orange) == "FFC200")
        #expect(ColorFormat.rgb.string(for: orange) == "255, 194, 0")
        #expect(ColorFormat.rgba.string(for: orange) == "rgba(255, 194, 0, 1)")
        #expect(ColorFormat.hsl.string(for: orange) == "hsl(46, 100%, 50%)")
        #expect(ColorFormat.csharp.string(for: orange) == "Color.FromArgb(255, 194, 0)")
        #expect(ColorFormat.android.string(for: orange) == "0xFFFFC200")
    }

    @Test func hslOfGreys() {
        #expect(ColorFormat.hsl.string(for: NSColor(hex: 0x000000)) == "hsl(0, 0%, 0%)")
        #expect(ColorFormat.hsl.string(for: NSColor(hex: 0xFFFFFF)) == "hsl(0, 0%, 100%)")
    }

    @Test func everyFormatHasATitleAndALabel() {
        for f in ColorFormat.allCases { #expect(!f.title.isEmpty && !f.label.isEmpty) }
    }

    @Test func wcagContrastOfTheExtremes() {
        let black = NSColor(hex: 0x000000), white = NSColor(hex: 0xFFFFFF)
        #expect(abs(ColorMath.wcagRatio(black, white) - 21) < 0.01)
        #expect(abs(ColorMath.wcagRatio(white, black) - 21) < 0.01)
        #expect(abs(ColorMath.wcagRatio(white, white) - 1) < 0.0001)
    }

    @Test func wcagContrastOfAKnownPair() {
        // #767676 on white is the classic AA threshold: just above 4.5:1.
        let r = ColorMath.wcagRatio(NSColor(hex: 0x767676), NSColor(hex: 0xFFFFFF))
        #expect(r > 4.5 && r < 4.6)
    }

    @Test func apcaSignFollowsPolarity() {
        let black = NSColor(hex: 0x000000), white = NSColor(hex: 0xFFFFFF)
        #expect(ColorMath.apca(text: black, background: white) > 90)
        #expect(ColorMath.apca(text: white, background: black) < -90)
        #expect(ColorMath.apca(text: white, background: white) == 0)
    }

    @Test func lumaWeights() {
        #expect(ColorStats.luma(255, 255, 255) == 255)
        #expect(ColorStats.luma(0, 0, 0) == 0)
        #expect(ColorStats.luma(0, 255, 0) > ColorStats.luma(255, 0, 0))
        #expect(ColorStats.luma(255, 0, 0) > ColorStats.luma(0, 0, 255))
    }

    @Test func statsOfASolidImage() throws {
        let image = try solid(0x336699)
        let s = try #require(ColorStats.compute(image))
        #expect(s.average == 0x336699 && s.darkest == 0x336699 && s.lightest == 0x336699)
        #expect(s.palette.count == 1)
    }

    @Test func statsOfATwoToneImage() throws {
        let ctx = try #require(CGContext(data: nil, width: 20, height: 10, bitsPerComponent: 8, bytesPerRow: 0, space: Renderer.sRGB,
                                         bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue))
        ctx.setFillColor(NSColor.black.cgColor); ctx.fill(CGRect(x: 0, y: 0, width: 10, height: 10))
        ctx.setFillColor(NSColor.white.cgColor); ctx.fill(CGRect(x: 10, y: 0, width: 10, height: 10))
        let image = try #require(ctx.makeImage())
        let s = try #require(ColorStats.compute(image))
        #expect(s.darkest == 0x000000 && s.lightest == 0xFFFFFF)
        #expect(s.palette.count == 2)
        let avg = Int(s.average & 0xFF)
        #expect((120...135).contains(avg))
    }

    @Test func averageColorOfASolidImage() throws {
        let image = try solid(0xFF0000)
        let c = try #require(ColorMath.averageColor(of: image))
        #expect(c.hexValue == 0xFF0000)
    }
}
