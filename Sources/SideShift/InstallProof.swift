import Foundation
#if canImport(StoreKit)
import StoreKit
#endif

/// Reads Apple's signed proof that this Apple account has the app, sent once with the install.
protocol InstallProofReading: Sendable {
    /// The `AppTransaction`'s JWS, or nil when Apple gives none in time (older iOS, offline, a simulator without StoreKit).
    func signedAppTransaction() async -> String?
}

struct SystemInstallProof: InstallProofReading {
    /// Apple may fetch the proof from the network on the first read. The install waits at most this long for it.
    var timeout: TimeInterval = 10

    func signedAppTransaction() async -> String? {
        #if canImport(StoreKit)
        guard #available(iOS 16.0, macOS 13.0, *) else { return nil }
        return await withTaskGroup(of: String?.self) { group in
            group.addTask {
                // The JWS is sent whether or not it verifies on the device: SideShift checks Apple's signature itself.
                guard let result = try? await AppTransaction.shared else { return nil }
                return result.jwsRepresentation
            }
            group.addTask {
                try? await Task.sleep(nanoseconds: UInt64(timeout * 1_000_000_000))
                return nil
            }
            let first = await group.next() ?? nil
            group.cancelAll()
            return first
        }
        #else
        return nil
        #endif
    }
}
