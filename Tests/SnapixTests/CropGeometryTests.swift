import CoreGraphics
import Testing
@testable import Snapix

@MainActor
@Suite("CropGeometry")
struct CropGeometryTests {
    let bounds = CGRect(x: 0, y: 0, width: 100, height: 100)

    @Test func freeDragKeepsTheDraggedRectangle() {
        let r = CropGeometry.rect(from: CGPoint(x: 10, y: 10), to: CGPoint(x: 50, y: 40), ratio: nil, bounds: bounds)
        #expect(r == CGRect(x: 10, y: 10, width: 40, height: 30))
    }

    @Test func dragBackwardsStillStartsAtTheCorner() {
        let r = CropGeometry.rect(from: CGPoint(x: 50, y: 50), to: CGPoint(x: 10, y: 20), ratio: nil, bounds: bounds)
        #expect(r == CGRect(x: 10, y: 20, width: 40, height: 30))
    }

    @Test func dragIsClampedToTheBounds() {
        let r = CropGeometry.rect(from: CGPoint(x: 80, y: 80), to: CGPoint(x: 500, y: 500), ratio: nil, bounds: bounds)
        #expect(r == CGRect(x: 80, y: 80, width: 20, height: 20))
        let back = CropGeometry.rect(from: CGPoint(x: 20, y: 20), to: CGPoint(x: -300, y: -300), ratio: nil, bounds: bounds)
        #expect(back == CGRect(x: 0, y: 0, width: 20, height: 20))
    }

    @Test func ratioShrinksTheLongerSide() {
        let square = CropGeometry.rect(from: .zero, to: CGPoint(x: 40, y: 20), ratio: 1, bounds: bounds)
        #expect(square.size == CGSize(width: 20, height: 20))
        let wide = CropGeometry.rect(from: .zero, to: CGPoint(x: 32, y: 90), ratio: 16.0 / 9, bounds: bounds)
        #expect(abs(wide.width / wide.height - 16.0 / 9) < 0.001)
        #expect(wide.width <= 32 && wide.height <= 90)
    }

    @Test func emptyDragStaysEmpty() {
        let r = CropGeometry.rect(from: CGPoint(x: 5, y: 5), to: CGPoint(x: 5, y: 5), ratio: 1, bounds: bounds)
        #expect(r.isEmpty)
    }

    @Test func refitKeepsTheCentre() {
        let r = CropGeometry.refit(CGRect(x: 10, y: 10, width: 40, height: 20), ratio: 1, bounds: bounds)
        #expect(r.size == CGSize(width: 20, height: 20))
        #expect(r.midX == 30 && r.midY == 20)
    }

    @Test func refitWithoutRatioIsANoOp() {
        let box = CGRect(x: 3, y: 4, width: 50, height: 60)
        #expect(CropGeometry.refit(box, ratio: nil, bounds: bounds) == box)
    }

    @Test func refitStaysInsideTheBounds() {
        let r = CropGeometry.refit(CGRect(x: 0, y: 0, width: 100, height: 100), ratio: 2, bounds: bounds)
        #expect(bounds.contains(r))
        #expect(abs(r.width / r.height - 2) < 0.001)
    }

    @Test func presetsStartFreeAndHaveUniqueLabels() {
        #expect(CropGeometry.ratios.first?.value == nil)
        #expect(Set(CropGeometry.ratios.map(\.label)).count == CropGeometry.ratios.count)
    }
}
