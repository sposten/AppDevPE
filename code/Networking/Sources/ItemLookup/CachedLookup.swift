import Foundation

/// Remembers answers on disk, so a barcode scanned once works offline.
public actor CachedLookup {
    private let lookup: ItemLookup
    private let file: URL
    private var saved: [String: ItemInfo]

    public init(lookup: ItemLookup, file: URL) {
        self.lookup = lookup
        self.file = file
        let data = try? Data(contentsOf: file)
        // A missing or damaged cache is an empty cache, never a crash.
        saved = data.flatMap { try? JSONDecoder().decode([String: ItemInfo].self, from: $0) } ?? [:]
    }

    public func item(barcode: String) async throws -> ItemInfo {
        do {
            let fresh = try await lookup.item(barcode: barcode)
            saved[barcode] = fresh
            try? JSONEncoder().encode(saved).write(to: file, options: .atomic)
            return fresh
        } catch LookupError.offline {
            if let old = saved[barcode] { return old }
            throw LookupError.offline
        }
    }
}
