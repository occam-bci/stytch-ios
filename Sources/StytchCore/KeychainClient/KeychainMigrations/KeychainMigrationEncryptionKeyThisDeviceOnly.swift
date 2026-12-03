import Security

struct KeychainMigrationEncryptionKeyThisDeviceOnly: KeychainMigration {
    static func run() throws {
        let status = SecItemUpdate(
            [kSecAttrService: KeychainItem.encryptionKey.name as CFString, kSecClass: kSecClassGenericPassword] as CFDictionary,
            [kSecAttrAccessible: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly] as CFDictionary
        )
        guard [errSecSuccess, errSecItemNotFound].contains(status) else {
            throw KeychainError.unhandledError(status: status)
        }
    }
}
