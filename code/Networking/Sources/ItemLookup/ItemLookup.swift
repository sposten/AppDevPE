import Foundation

public struct ItemInfo: Codable, Equatable, Sendable {
    public let barcode: String
    public let name: String
    public let maker: String?
}

public enum LookupError: Error, Equatable {
    case notFound            // the server answered: no such item
    case offline             // no usable connection
    case server(status: Int) // the server is having a bad day
    case badData             // it answered, but not with what we expected
}

/// Looks up a product name by barcode.
public struct ItemLookup: Sendable {
    let base: URL
    let session: URLSession
    let retryDelay: Duration

    public init(base: URL, session: URLSession = .shared,
                retryDelay: Duration = .seconds(1)) {
        self.base = base
        self.session = session
        self.retryDelay = retryDelay
    }

    public func item(barcode: String) async throws -> ItemInfo {
        var request = URLRequest(url: base.appending(path: "items/\(barcode)"))
        request.timeoutInterval = 10
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let attempts = 3
        for attempt in 1...attempts {
            do {
                return try await fetch(request)
            } catch LookupError.server where attempt < attempts {
                // Reading is safe to repeat. Wait longer each time: 1x, then 2x.
                try await Task.sleep(for: retryDelay * attempt)
            }
        }
        throw LookupError.badData // not reachable; the last attempt throws
    }

    private func fetch(_ request: URLRequest) async throws -> ItemInfo {
        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch let error as URLError where error.code != .cancelled {
            throw LookupError.offline
        }
        guard let http = response as? HTTPURLResponse else { throw LookupError.badData }
        switch http.statusCode {
        case 200:
            do { return try JSONDecoder().decode(ItemInfo.self, from: data) }
            catch { throw LookupError.badData }
        case 404: throw LookupError.notFound
        case 500...599: throw LookupError.server(status: http.statusCode)
        default: throw LookupError.badData
        }
    }
}
