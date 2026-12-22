import Foundation
import Testing
@testable import ItemLookup

/// Answers requests from a script, so the tests never touch the network.
final class StubProtocol: URLProtocol, @unchecked Sendable {
    enum Reply { case status(Int, String), failure(URLError.Code) }
    nonisolated(unsafe) static var replies: [Reply] = []
    nonisolated(unsafe) static var requestCount = 0

    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }
    override func stopLoading() {}
    override func startLoading() {
        Self.requestCount += 1
        switch Self.replies.removeFirst() {
        case .status(let code, let body):
            let response = HTTPURLResponse(url: request.url!, statusCode: code,
                                           httpVersion: nil, headerFields: nil)!
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            client?.urlProtocol(self, didLoad: Data(body.utf8))
            client?.urlProtocolDidFinishLoading(self)
        case .failure(let code):
            client?.urlProtocol(self, didFailWithError: URLError(code))
        }
    }
}

@Suite(.serialized) struct ItemLookupTests {
    let drill = #"{"barcode":"0123","name":"Cordless drill","maker":null}"#
    let lookup: ItemLookup

    init() {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StubProtocol.self]
        lookup = ItemLookup(base: URL(string: "https://api.example.com")!,
                            session: URLSession(configuration: configuration),
                            retryDelay: .milliseconds(1))
        StubProtocol.requestCount = 0
    }

    @Test func decodesAGoodAnswer() async throws {
        StubProtocol.replies = [.status(200, drill)]
        #expect(try await lookup.item(barcode: "0123").name == "Cordless drill")
    }

    @Test func retriesAServerErrorThenSucceeds() async throws {
        StubProtocol.replies = [.status(503, ""), .status(500, ""), .status(200, drill)]
        #expect(try await lookup.item(barcode: "0123").barcode == "0123")
        #expect(StubProtocol.requestCount == 3)
    }

    @Test func givesUpAfterThreeTries() async {
        StubProtocol.replies = [.status(503, ""), .status(503, ""), .status(503, "")]
        await #expect(throws: LookupError.server(status: 503)) {
            try await lookup.item(barcode: "0123")
        }
    }

    @Test func doesNotRetryNotFound() async {
        StubProtocol.replies = [.status(404, "")]
        await #expect(throws: LookupError.notFound) { try await lookup.item(barcode: "9") }
        #expect(StubProtocol.requestCount == 1)
    }

    @Test func surprisesAreBadData() async {
        StubProtocol.replies = [.status(200, "<html>Please log in to the hotel Wi-Fi</html>")]
        await #expect(throws: LookupError.badData) { try await lookup.item(barcode: "0123") }
    }

    @Test func offlineFallsBackToTheCache() async throws {
        let file = FileManager.default.temporaryDirectory.appending(path: "\(UUID()).json")
        defer { try? FileManager.default.removeItem(at: file) }
        StubProtocol.replies = [.status(200, drill)]
        _ = try await CachedLookup(lookup: lookup, file: file).item(barcode: "0123")

        // A new instance, as if the app had been quit and reopened.
        let reopened = CachedLookup(lookup: lookup, file: file)
        StubProtocol.replies = [.failure(.notConnectedToInternet), .failure(.notConnectedToInternet)]
        #expect(try await reopened.item(barcode: "0123").name == "Cordless drill")
        await #expect(throws: LookupError.offline) { try await reopened.item(barcode: "9999") }
    }
}
