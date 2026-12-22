import Foundation
import SwiftData

/// Every change to a loan goes through here, so saving and reminders
/// can't get out of step. Views read with @Query and write with this.
final class LoanBook {
    private let context: ModelContext
    let reminders: any ReminderScheduling
    private let now: () -> Date

    init(context: ModelContext,
         reminders: any ReminderScheduling,
         now: @escaping () -> Date = { .now }) {
        self.context = context
        self.reminders = reminders
        self.now = now
    }

    enum BookError: Error { case invalidDraft }

    @discardableResult
    func add(_ draft: LoanDraft) throws -> Loan {
        guard draft.problems.isEmpty else { throw BookError.invalidDraft }
        let loan = Loan(draft: draft)
        context.insert(loan)
        try save()
        updateReminder(for: loan)
        return loan
    }

    func update(_ loan: Loan, from draft: LoanDraft) throws {
        guard draft.problems.isEmpty else { throw BookError.invalidDraft }
        loan.item = draft.trimmedItem
        loan.borrower = draft.trimmedBorrower
        loan.note = draft.note
        loan.lentKey = draft.lent.key
        loan.dueKey = draft.due?.key
        loan.wantsReminder = draft.wantsReminder && draft.due != nil
        try save()
        updateReminder(for: loan)
    }

    func markReturned(_ loan: Loan) throws {
        loan.returnedKey = CalendarDay(now()).key
        try save()
        updateReminder(for: loan)
    }

    func markOut(_ loan: Loan) throws {
        loan.returnedKey = nil
        try save()
        updateReminder(for: loan)
    }

    func delete(_ loan: Loan) throws {
        let id = loan.id
        context.delete(loan)
        try save()
        reminders.cancel(id: id)
    }

    private func save() throws {
        do {
            try context.save()
        } catch {
            context.rollback()
            throw error
        }
    }

    private func updateReminder(for loan: Loan) {
        reminders.cancel(id: loan.id)
        guard loan.wantsReminder, loan.returnedKey == nil, let due = loan.due,
              let plan = ReminderPlan(due: due, now: now()) else { return }
        reminders.schedule(id: loan.id, item: loan.item, borrower: loan.borrower, plan: plan)
    }
}
