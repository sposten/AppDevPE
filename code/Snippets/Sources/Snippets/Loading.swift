import SwiftUI

enum Loading<Value> {
    case loading
    case loaded(Value)
    case failed(LocalizedStringResource)
}

struct ForecastView: View {
    let fetch: () async throws -> String
    @State private var state = Loading<String>.loading

    var body: some View {
        Group {
            switch state {
            case .loading:
                ProgressView("Getting the forecast")
            case .loaded(let text):
                Text(text)
            case .failed(let why):
                ContentUnavailableView {
                    Label("No forecast", systemImage: "wifi.slash")
                } description: {
                    Text(why)
                } actions: {
                    Button("Try again") { Task { await load() } }
                }
            }
        }
        .task { await load() }   // cancelled for you when the view goes away
    }

    private func load() async {
        state = .loading
        do {
            state = .loaded(try await fetch())
        } catch is CancellationError {
            // The person left. Say nothing.
        } catch {
            state = .failed("Check your connection and try again.")
        }
    }
}
