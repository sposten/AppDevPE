import Foundation

/// What the form edits. Nothing reaches the database until it's valid.
nonisolated struct LoanDraft: Equatable, Sendable {
    var item = ""
    var borrower = ""
    var note = ""
    var lent: CalendarDay
    var due: CalendarDay?
    var wantsReminder = false

    init(today: CalendarDay) {
        lent = today
    }

    var trimmedItem: String {
        item.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var trimmedBorrower: String {
        borrower.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    enum Problem: Equatable {
        case missingItem, missingBorrower, dueBeforeLent

        var message: LocalizedStringResource {
            switch self {
            case .missingItem: "Say what you lent."
            case .missingBorrower: "Say who has it."
            case .dueBeforeLent: "The return date is before the day you lent it."
            }
        }
    }

    var problems: [Problem] {
        var found: [Problem] = []
        if trimmedItem.isEmpty { found.append(.missingItem) }
        if trimmedBorrower.isEmpty { found.append(.missingBorrower) }
        if let due, due < lent { found.append(.dueBeforeLent) }
        return found
    }
}

extension LoanDraft {
    init(editing loan: Loan) {
        self.init(today: loan.lent)
        item = loan.item
        borrower = loan.borrower
        note = loan.note
        due = loan.due
        wantsReminder = loan.wantsReminder
    }
}
