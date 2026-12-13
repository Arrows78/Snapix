import Foundation
import Testing
@testable import Snapix

@MainActor
@Suite("Settings backup")
struct SettingsBackupTests {
    private func store() throws -> (UserDefaults, () -> Void) {
        let name = "snapix.tests.\(UUID().uuidString)"
        let d = try #require(UserDefaults(suiteName: name))
        return (d, { d.removePersistentDomain(forName: name) })
    }

    @Test func secretsAreNotBackedUp() {
        #expect(!Pref.isBackedUp("uploadAuthHeader"))
        #expect(!Pref.isBackedUp("ocrAPIKey"))
        #expect(!Pref.isBackedUp("s3AccessKey"))
        #expect(Pref.isBackedUp("afterCopy"))
        #expect(Pref.isBackedUp("hotkey.area"))
        #expect(!Pref.isBackedUp("someRandomKey"))
    }

    @Test func updateCheckIsOnByDefault() {
        #expect(Pref.defaults["updateCheckAtLaunch"] as? Bool == true)
    }

    @Test func backupAndRestore() throws {
        let (a, cleanA) = try store(); defer { cleanA() }
        let (b, cleanB) = try store(); defer { cleanB() }
        a.set("beta", forKey: "updateChannel")
        a.set("secret", forKey: "ocrAPIKey")
        let data = try #require(Pref.backupData(from: a))
        #expect(Pref.restore(data, into: b) == 1)
        #expect(b.string(forKey: "updateChannel") == "beta")
        #expect(b.string(forKey: "ocrAPIKey") == nil)
    }

    @Test func restoreRefusesAFileThatIsNotABackup() throws {
        let (d, cleanup) = try store(); defer { cleanup() }
        #expect(Pref.restore(Data("hello".utf8), into: d) == nil)
    }

    @Test func resetAllClearsBackedUpKeys() throws {
        let (d, cleanup) = try store(); defer { cleanup() }
        d.set("beta", forKey: "updateChannel")
        d.set("keep", forKey: "unrelated")
        Pref.resetAll(in: d)
        #expect(d.string(forKey: "updateChannel") == nil)
        #expect(d.string(forKey: "unrelated") == "keep")
    }
}

@MainActor
@Suite("UpdateCheck")
struct UpdateCheckTests {
    @Test func comparesSemanticVersions() {
        #expect(UpdateCheck.isNewer("v1.2.0", than: "1.1.9"))
        #expect(UpdateCheck.isNewer("1.10", than: "1.9.5"))
        #expect(UpdateCheck.isNewer("2", than: "1.9"))
        #expect(!UpdateCheck.isNewer("v1.0.0", than: "1.0.0"))
        #expect(!UpdateCheck.isNewer("1.0", than: "1.0.1"))
    }

    private func release(_ assets: [(String, String)]) -> [String: Any] {
        ["assets": assets.map { ["name": $0.0, "browser_download_url": $0.1] }]
    }

    @Test func prefersTheDiskImage() {
        let r = release([("Snapix.zip", "https://github.com/x/y/releases/download/v1/Snapix.zip"), ("Snapix.dmg", "https://github.com/x/y/releases/download/v1/Snapix.dmg")])
        #expect(UpdateCheck.pickAsset(from: r)?.name == "Snapix.dmg")
    }

    @Test func refusesDownloadsFromOutsideGitHubOrWithoutHTTPS() {
        let r = release([("Snapix.dmg", "http://github.com/Snapix.dmg"), ("Snapix.zip", "https://evil.example.com/Snapix.zip")])
        #expect(UpdateCheck.pickAsset(from: r) == nil)
        #expect(UpdateCheck.pickAsset(from: [:]) == nil)
    }

    @Test func betaChannelSeesPrereleasesAndNeverDrafts() {
        let releases: [[String: Any]] = [
            ["tag_name": "v3.0.0", "draft": true],
            ["tag_name": "v2.0.0-beta", "prerelease": true],
            ["tag_name": "v1.8.0"],
        ]
        #expect(UpdateCheck.pick(from: releases, includePrereleases: true)?["tag_name"] as? String == "v2.0.0-beta")
        #expect(UpdateCheck.pick(from: releases, includePrereleases: false)?["tag_name"] as? String == "v1.8.0")
    }
}
