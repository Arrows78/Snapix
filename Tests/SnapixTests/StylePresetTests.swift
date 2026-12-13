import Foundation
import Testing
@testable import Snapix

@MainActor
@Suite("StylePreset")
struct StylePresetTests {
    private func store() throws -> (UserDefaults, () -> Void) {
        let name = "snapix.tests.\(UUID().uuidString)"
        let d = try #require(UserDefaults(suiteName: name))
        return (d, { d.removePersistentDomain(forName: name) })
    }

    @Test func builtInLooksAreDistinct() {
        #expect(StylePreset.builtIn.count == 4)
        #expect(Set(StylePreset.builtIn.map(\.name)).count == 4)
    }

    @Test func startsEmpty() throws {
        let (d, cleanup) = try store(); defer { cleanup() }
        #expect(StylePreset.saved(in: d).isEmpty)
    }

    @Test func saveThenReadBack() throws {
        let (d, cleanup) = try store(); defer { cleanup() }
        let p = StylePreset(name: "Mine", colorHex: 0x112233, width: 5, arrowStyle: 2, filled: true)
        StylePreset.save(p, in: d)
        #expect(StylePreset.saved(in: d) == [p])
    }

    @Test func savingTheSameNameReplacesIt() throws {
        let (d, cleanup) = try store(); defer { cleanup() }
        StylePreset.save(StylePreset(name: "A", colorHex: 1, width: 1), in: d)
        StylePreset.save(StylePreset(name: "B", colorHex: 2, width: 2), in: d)
        StylePreset.save(StylePreset(name: "A", colorHex: 3, width: 9), in: d)
        let list = StylePreset.saved(in: d)
        #expect(list.map(\.name).sorted() == ["A", "B"])
        #expect(list.first { $0.name == "A" }?.width == 9)
    }

    @Test func deleteRemovesOnlyThatPreset() throws {
        let (d, cleanup) = try store(); defer { cleanup() }
        StylePreset.save(StylePreset(name: "A", colorHex: 1, width: 1), in: d)
        StylePreset.save(StylePreset(name: "B", colorHex: 2, width: 2), in: d)
        StylePreset.delete(named: "A", in: d)
        #expect(StylePreset.saved(in: d).map(\.name) == ["B"])
    }

    @Test func corruptDataReadsAsEmpty() throws {
        let (d, cleanup) = try store(); defer { cleanup() }
        d.set(Data("not json".utf8), forKey: "stylePresets")
        #expect(StylePreset.saved(in: d).isEmpty)
    }

    @Test func colorMatchesItsHex() {
        let c = StylePreset(name: "x", colorHex: 0xFF8000, width: 1).color
        #expect(c.hexValue == 0xFF8000)
    }
}
