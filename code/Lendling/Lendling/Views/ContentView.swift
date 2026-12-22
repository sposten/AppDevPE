import SwiftData
import SwiftUI

struct ContentView: View {
    let book: LoanBook

    @Environment(\.scenePhase) private var scenePhase
    @State private var selection: Loan?
    @State private var today = CalendarDay(.now)

    var body: some View {
        NavigationSplitView {
            LoanListView(book: book, today: today, selection: $selection)
        } detail: {
            NavigationStack {
                if let selection {
                    LoanDetailView(book: book, loan: selection, today: today) {
                        self.selection = nil
                    }
                } else {
                    ContentUnavailableView(
                        "Pick a loan", systemImage: "shippingbox",
                        description: Text("Its details show up here."))
                }
            }
        }
        // "Due tomorrow" goes stale at midnight, so check the date again.
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { today = CalendarDay(.now) }
        }
        .onReceive(NotificationCenter.default
            .publisher(for: .NSCalendarDayChanged)
            .receive(on: DispatchQueue.main)) { _ in
                today = CalendarDay(.now)
            }
    }
}
