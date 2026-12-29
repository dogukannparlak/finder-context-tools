import Foundation
import Synchronization

package enum AppLanguage: String, Sendable {
    case system
    case english = "en"
    case turkish = "tr"

    package func code(preferred: [String] = Locale.preferredLanguages) -> String {
        guard self == .system else { return rawValue }
        return preferred.first?.split(whereSeparator: { $0 == "-" || $0 == "_" }).first?.lowercased() == "tr"
            ? "tr" : "en"
    }

    private static func resources(_ code: String) -> Bundle? {
        Bundle.main.url(forResource: code, withExtension: "lproj").flatMap(Bundle.init(url:))
    }

    private static let catalogs = ["en": resources("en"), "tr": resources("tr")].compactMapValues { $0 }
    private static let active = Mutex(AppLanguage.system.code())

    package func apply() {
        let language = code()
        Self.active.withLock { $0 = language }
    }

    fileprivate static func localized(_ key: String) -> String {
        let language = active.withLock { $0 }
        return (catalogs[language] ?? Bundle.main).localizedString(forKey: key, value: nil, table: nil)
    }
}

package func label(_ key: String) -> String {
    AppLanguage.localized(key)
}
