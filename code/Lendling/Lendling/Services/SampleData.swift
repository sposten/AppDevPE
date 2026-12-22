import Foundation

/// Made-up loans for previews, UI tests and store screenshots.
enum SampleData {
    static func fill(_ book: LoanBook, today: CalendarDay) {
        func lend(_ item: String, to borrower: String, ago: Int, due: Int?, note: String = "") -> Loan? {
            var draft = LoanDraft(today: today.adding(days: -ago))
            draft.item = item
            draft.borrower = borrower
            draft.due = due.map { today.adding(days: $0) }
            draft.note = note
            return try? book.add(draft)
        }
        _ = lend("Cordless drill", to: "Jordan", ago: 21, due: -4, note: "Two batteries and the charger")
        _ = lend("Camping stove", to: "Priya", ago: 5, due: 1)
        _ = lend("Rain jacket", to: "Alex", ago: 2, due: 12)
        _ = lend("Board game", to: "Morgan", ago: 40, due: nil)
        if let ladder = lend("Step ladder", to: "Priya", ago: 30, due: -10) {
            try? book.markReturned(ladder)
        }
    }
}
