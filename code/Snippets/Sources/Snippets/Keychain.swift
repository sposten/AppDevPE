import Foundation
import Security

struct KeychainError: Error { let status: OSStatus }

/// Stores one small secret, such as a sign-in token, per account name.
nonisolated enum TokenVault {
    private static func query(_ account: String) -> [CFString: Any] {
        [kSecClass: kSecClassGenericPassword,
         kSecAttrService: "com.example.lendling",
         kSecAttrAccount: account]
    }

    static func save(_ token: String, account: String) throws {
        SecItemDelete(query(account) as CFDictionary)
        var item = query(account)
        item[kSecValueData] = Data(token.utf8)
        // Readable after the first unlock, and never restored to another device.
        item[kSecAttrAccessible] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        let status = SecItemAdd(item as CFDictionary, nil)
        guard status == errSecSuccess else { throw KeychainError(status: status) }
    }

    static func read(account: String) throws -> String? {
        var item = query(account)
        item[kSecReturnData] = true
        var result: CFTypeRef?
        let status = SecItemCopyMatching(item as CFDictionary, &result)
        if status == errSecItemNotFound { return nil }
        guard status == errSecSuccess, let data = result as? Data else {
            throw KeychainError(status: status)
        }
        return String(decoding: data, as: UTF8.self)
    }

    static func delete(account: String) {
        SecItemDelete(query(account) as CFDictionary)
    }
}
