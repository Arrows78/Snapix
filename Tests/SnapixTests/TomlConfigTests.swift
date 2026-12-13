import Foundation
import Testing
@testable import Snapix

@MainActor
@Suite("TomlConfig")
struct TomlConfigTests {
    @Test func roundTripsEveryKindOfValue() {
        let payload = Data([0, 1, 2, 250, 255])
        let settings: [String: Any] = ["flag": true, "off": false, "count": 7, "ratio": 1.5, "name": "Snapix", "blob": payload]
        let back = TomlConfig.decode(TomlConfig.encode(settings))
        #expect(back["flag"] as? Bool == true)
        #expect(back["off"] as? Bool == false)
        #expect(back["count"] as? Int == 7)
        #expect(back["ratio"] as? Double == 1.5)
        #expect(back["name"] as? String == "Snapix")
        #expect(back["blob"] as? Data == payload)
    }

    @Test func escapesQuotesBackslashesAndNewlines() {
        let tricky = "say \"hi\"\\ then\nbye"
        #expect(TomlConfig.decode(TomlConfig.encode(["t": tricky]))["t"] as? String == tricky)
    }

    @Test func encodedKeysAreSorted() {
        let text = TomlConfig.encode(["b": 2, "a": 1, "c": 3])
        let keys = text.split(separator: "\n").filter { $0.hasPrefix("\"") }.map { $0.prefix { $0 != "=" }.trimmingCharacters(in: .whitespaces) }
        #expect(keys == ["\"a\"", "\"b\"", "\"c\""])
    }

    @Test func decodeToleratesCommentsSectionsAndBareKeys() {
        let text = """
        # a comment
        [settings]

        afterCopy = true   # trailing comment
        "quoted" = "a # not a comment"
        delay = 5
        [other]
        weight = 0.25
        """
        let d = TomlConfig.decode(text)
        #expect(d["afterCopy"] as? Bool == true)
        #expect(d["quoted"] as? String == "a # not a comment")
        #expect(d["delay"] as? Int == 5)
        #expect(d["weight"] as? Double == 0.25)
    }

    @Test func decodeIgnoresLinesWithoutAKey() {
        #expect(TomlConfig.decode("just words\n= 3\n").isEmpty)
    }

    @Test func configFileCanBeWrittenAndAppliedToAnotherStore() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("snapix-test-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: dir) }
        let file = dir.appendingPathComponent("config.toml")
        let name = "snapix.tests.\(UUID().uuidString)"
        let source = try #require(UserDefaults(suiteName: name))
        defer { source.removePersistentDomain(forName: name) }
        source.set(true, forKey: "afterCopy")
        source.set("beta", forKey: "updateChannel")
        #expect(Pref.writeConfigFile(to: file, from: source))

        let name2 = name + ".b"
        let target = try #require(UserDefaults(suiteName: name2))
        defer { target.removePersistentDomain(forName: name2) }
        #expect((Pref.applyConfigFile(at: file, into: target) ?? 0) >= 2)
        #expect(target.bool(forKey: "afterCopy"))
        #expect(target.string(forKey: "updateChannel") == "beta")
    }

    @Test func secretsNeverReachTheConfigFile() throws {
        let name = "snapix.tests.\(UUID().uuidString)"
        let store = try #require(UserDefaults(suiteName: name))
        defer { store.removePersistentDomain(forName: name) }
        store.set("hunter2", forKey: "ocrAPIKey")
        store.set("Bearer abc", forKey: "uploadAuthHeader")
        store.set("AKIA123", forKey: "s3AccessKey")
        let text = TomlConfig.encode(Pref.configDictionary(from: store))
        #expect(!text.contains("hunter2") && !text.contains("Bearer abc") && !text.contains("AKIA123"))
    }
}
