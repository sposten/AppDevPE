import Observation
import StoreKit

@Observable
final class Store {
    static let unlockID = "com.example.lendling.unlock"

    private(set) var product: Product?
    private(set) var isUnlocked = false

    /// Call once from the app's root view with .task { await store.run() }
    func run() async {
        product = try? await Product.products(for: [Self.unlockID]).first
        await refresh()
        // Purchases can also arrive from another device, or after a parent
        // approves one. Listen for as long as the app is open.
        for await update in Transaction.updates {
            if case .verified(let transaction) = update {
                await transaction.finish()
            }
            await refresh()
        }
    }

    func buy() async throws {
        guard let product else { return }
        switch try await product.purchase() {
        case .success(.verified(let transaction)):
            await transaction.finish()
            await refresh()
        case .success(.unverified), .userCancelled, .pending:
            break   // unlock nothing
        @unknown default:
            break
        }
    }

    /// Behind a "Restore purchases" button.
    func restore() async throws {
        try await AppStore.sync()
        await refresh()
    }

    private func refresh() async {
        var unlocked = false
        for await entitlement in Transaction.currentEntitlements {
            if case .verified(let transaction) = entitlement,
               transaction.productID == Self.unlockID,
               transaction.revocationDate == nil {
                unlocked = true
            }
        }
        isUnlocked = unlocked
    }
}
