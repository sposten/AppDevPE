import SwiftData
import SwiftUI

@main
struct LendlingApp: App {
    private let container: ModelContainer
    private let book: LoanBook

    init() {
        let arguments = ProcessInfo.processInfo.arguments
        let isUITest = arguments.contains("-uiTesting")

        do {
            let configuration = ModelConfiguration(isStoredInMemoryOnly: isUITest)
            container = try ModelContainer(for: Loan.self, configurations: configuration)
        } catch {
            // Nothing in the app works without its store, so stop loudly.
            fatalError("Could not open the loan store: \(error)")
        }

        let scheduler: any ReminderScheduling = isUITest
            ? SilentReminderScheduler()
            : NotificationReminderScheduler()
        book = LoanBook(context: container.mainContext, reminders: scheduler)

        if isUITest, arguments.contains("-sampleData") {
            SampleData.fill(book, today: CalendarDay(.now))
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView(book: book)
        }
        .modelContainer(container)
    }
}
