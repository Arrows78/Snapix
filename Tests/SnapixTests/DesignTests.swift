import SwiftUI
import Testing
@testable import Snapix

@MainActor
@Suite("Design tokens")
struct DesignTests {
    @Test func spacingIsOnAFourPointGrid() {
        let steps: [CGFloat] = [Design.Space.xs, Design.Space.s, Design.Space.m, Design.Space.l, Design.Space.xl, Design.Space.xxl, Design.Space.xxxl]
        #expect(steps.allSatisfy { $0.truncatingRemainder(dividingBy: 4) == 0 })
        #expect(steps == steps.sorted())
        #expect(Design.Space.hairline == 2)
    }

    @Test func radiiGrowFromChipToCard() {
        #expect(Design.chipRadius < Design.rowRadius && Design.rowRadius < Design.tileRadius && Design.tileRadius < Design.cardRadius)
    }
}
