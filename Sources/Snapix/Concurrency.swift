import Foundation

/// Runs `body` on the main thread, from background work (Vision, URLSession, export callbacks).
/// The closure is `@MainActor`, so what it captures never crosses an isolation boundary unchecked.
nonisolated func onMain(_ body: @escaping @MainActor @Sendable () -> Void) {
    DispatchQueue.main.async { MainActor.assumeIsolated { body() } }
}
