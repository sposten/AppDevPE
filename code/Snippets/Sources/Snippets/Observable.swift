import Observation
import SwiftUI

@Observable
final class Stopwatch {
    private(set) var laps: [Double] = []
    var best: Double? { laps.min() }

    func add(_ seconds: Double) { laps.append(seconds) }
}

struct StopwatchView: View {
    @State private var watch = Stopwatch()

    var body: some View {
        List {
            if let best = watch.best {
                Text("Best: \(best, format: .number.precision(.fractionLength(1))) s")
            }
            Button("Add a random lap") {
                watch.add(.random(in: 40...60))
            }
        }
    }
}
