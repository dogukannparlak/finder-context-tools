import Foundation
import Security

package enum Installer {
    private static func run(_ executable: String, _ arguments: [String]) throws {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: executable)
        process.arguments = arguments
        process.standardInput = FileHandle.nullDevice
        process.standardOutput = FileHandle.nullDevice
        try process.run()
        process.waitUntilExit()
        guard process.terminationStatus == 0 else { throw CocoaError(.fileReadCorruptFile) }
    }

    private static func code(_ url: URL) throws -> SecStaticCode {
        var result: SecStaticCode?
        guard SecStaticCodeCreateWithPath(url as CFURL, [], &result) == errSecSuccess, let result else {
            throw CocoaError(.executableNotLoadable)
        }
        return result
    }

    private static func validate(_ candidate: URL, installed: URL, version: String) throws {
        let original = try code(installed)
        let replacement = try code(candidate)
        var requirement: SecRequirement?
        let checks = SecCSFlags(rawValue: kSecCSCheckAllArchitectures | kSecCSCheckNestedCode | kSecCSStrictValidate)
        guard SecCodeCopyDesignatedRequirement(original, [], &requirement) == errSecSuccess,
              let requirement,
              SecStaticCodeCheckValidity(replacement, checks, requirement) == errSecSuccess else {
            throw CocoaError(.executableNotLoadable)
        }
        let plist = try Data(contentsOf: candidate.appendingPathComponent("Contents/Info.plist"))
        let info = try PropertyListSerialization.propertyList(from: plist, format: nil) as? [String: Any]
        guard info?["CFBundleShortVersionString"] as? String == version,
              info?["CFBundleIdentifier"] as? String == "com.dogukannparlak.FinderContextTools" else {
            throw CocoaError(.fileReadCorruptFile)
        }
    }

    // Doğrulanan kopya, atomik takas için mevcut uygulamayla aynı diskte kalır.
    package static func prepare(data: Data, installed: URL, version: String) throws -> URL {
        let manager = FileManager.default
        let root = try manager.url(for: .itemReplacementDirectory, in: .userDomainMask,
                                   appropriateFor: installed, create: true)
        let mount = root.appendingPathComponent("volume")
        let image = root.appendingPathComponent("update.dmg")
        let staged = root.appendingPathComponent("FinderContextTools.app")
        defer { try? manager.removeItem(at: image) }
        do {
            try data.write(to: image, options: .withoutOverwriting)
            try manager.createDirectory(at: mount, withIntermediateDirectories: false)
            try run("/usr/bin/hdiutil", ["attach", "-readonly", "-nobrowse", "-noautoopen",
                                        "-mountpoint", mount.path, image.path])
            do {
                let source = mount.appendingPathComponent(staged.lastPathComponent)
                guard try source.resourceValues(forKeys: [.isSymbolicLinkKey]).isSymbolicLink == false else {
                    throw CocoaError(.fileReadCorruptFile)
                }
                try manager.copyItem(at: source, to: staged)
            } catch {
                try? run("/usr/bin/hdiutil", ["detach", mount.path])
                throw error
            }
            try run("/usr/bin/hdiutil", ["detach", mount.path])
            try validate(staged, installed: installed, version: version)
            return staged
        } catch {
            try? manager.removeItem(at: staged)
            throw error
        }
    }

    package static func swap(_ installed: URL, _ staged: URL) throws {
        guard renamex_np(installed.path, staged.path, UInt32(RENAME_SWAP)) == 0 else {
            throw POSIXError(POSIXErrorCode(rawValue: errno) ?? .EIO)
        }
    }
}
