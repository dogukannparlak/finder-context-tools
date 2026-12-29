import Foundation
import CryptoKit

package enum Release {
    package static func newer(_ candidate: String, than current: String) -> Bool {
        let parts = candidate.components(separatedBy: ".")
        return parts.count == 3 && parts.allSatisfy { UInt($0) != nil } &&
            candidate.compare(current, options: .numeric) == .orderedDescending
    }

    package static func matches(data: Data, name: String, manifest: String) -> Bool {
        let hash = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
        return manifest.split(whereSeparator: \.isNewline).contains { line in
            line.split(whereSeparator: \.isWhitespace).map(String.init) == [hash, name]
        }
    }
}
