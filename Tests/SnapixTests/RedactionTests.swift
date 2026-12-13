import Foundation
import Testing
@testable import Snapix

@MainActor
@Suite("Redaction")
struct RedactionTests {
    private func found(_ text: String) -> [String] {
        Redaction.ranges(in: text).map { String(text[$0]) }
    }

    @Test func findsAnEmailAddress() {
        #expect(found("write to jo.doe+x@example.com today") == ["jo.doe+x@example.com"])
    }

    @Test func findsAnIPv4Address() {
        #expect(found("host 192.168.1.10 is up") == ["192.168.1.10"])
        #expect(!found("host 999.168.1.10 is up").contains("999.168.1.10"))
    }

    @Test func findsAKnownTokenShape() {
        let token = "ghp_" + String(repeating: "a1B2", count: 6)
        #expect(found("token \(token) leaked").contains(token))
    }

    @Test func plainSentencesAreLeftAlone() {
        #expect(found("The quick brown fox jumps over the lazy dog.").isEmpty)
    }

    @Test func overlappingHitsCountOnce() {
        // A card number also looks like a phone number: one box, not two.
        #expect(found("pay with 4111 1111 1111 1111 now") == ["4111 1111 1111 1111"])
    }

    @Test func luhnAcceptsValidCardNumbersOnly() {
        #expect(Redaction.luhn("4111111111111111"))
        #expect(Redaction.luhn("5500005555555559"))
        #expect(!Redaction.luhn("4111111111111112"))
        #expect(!Redaction.luhn("41111111x1111111"))
    }

    @Test func ibanChecksum() {
        #expect(Redaction.ibanChecksum("FR14 2004 1010 0505 0001 3M02 606"))
        #expect(Redaction.ibanChecksum("GB82WEST12345698765432"))
        #expect(!Redaction.ibanChecksum("GB82WEST12345698765433"))
        #expect(!Redaction.ibanChecksum("FR14"))
    }

    @Test func datesAndDecimalsAreNotPhoneNumbers() {
        #expect(Redaction.looksLikeDateOrDecimal("2024-11-07"))
        #expect(Redaction.looksLikeDateOrDecimal("07/11/2024"))
        #expect(Redaction.looksLikeDateOrDecimal("3.14159"))
        #expect(!Redaction.looksLikeDateOrDecimal("+33 6 12 34 56 78"))
    }

    @Test func everyKindHasADistinctPreferenceKey() {
        let keys = Redaction.Kind.allCases.map(\.prefKey)
        #expect(Set(keys).count == keys.count)
        #expect(keys.allSatisfy { $0.hasPrefix("redact.") })
    }
}
