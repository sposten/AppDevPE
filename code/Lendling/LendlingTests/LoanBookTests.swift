import Foundation
import SwiftData
import Testing
@testable import Lendling

/// Records what the app asked for instead of bothering anyone.
final class SpyScheduler: ReminderScheduling {
    var scheduled: [UUID: ReminderPlan] = [:]
    func requestPermission() async -> Bool { true }
    func schedule(id: UUID, item: String, borrower: String, plan: ReminderPlan) {
        scheduled[id] = plan
    }
    func cancel(id: UUID) { scheduled[id] = nil }
}

struct LoanBookTests {
    let container: ModelContainer
    let spy = SpyScheduler()
    let book: LoanBook
    let today = CalendarDay(year: 2026, month: 12, day: 22)

    init() throws {
        container = try ModelContainer(
            for: Loan.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        let noon = today.date()
        book = LoanBook(context: container.mainContext, reminders: spy, now: { noon })
    }

    func draft(_ item: String = "Drill", due: Int? = nil, remind: Bool = false) -> LoanDraft {
        var draft = LoanDraft(today: today)
        draft.item = item
        draft.borrower = "Jordan"
        draft.due = due.map { today.adding(days: $0) }
        draft.wantsReminder = remind
        return draft
    }

    func storedLoans() throws -> [Loan] {
        try container.mainContext.fetch(FetchDescriptor<Loan>())
    }

    @Test func addingTrimsAndSaves() throws {
        try book.add(draft("  Drill \n"))
        #expect(try storedLoans().map(\.item) == ["Drill"])
    }

    @Test func emptyDraftIsRefused() throws {
        #expect(throws: LoanBook.BookError.self) {
            try book.add(LoanDraft(today: today))
        }
        #expect(try storedLoans().isEmpty)
    }

    @Test func dueBeforeLentIsAProblem() {
        #expect(draft(due: -1).problems == [.dueBeforeLent])
    }

    @Test func returningALoanCancelsItsReminder() throws {
        let loan = try book.add(draft(due: 5, remind: true))
        #expect(spy.scheduled[loan.id]?.day == today.adding(days: 4))
        try book.markReturned(loan)
        #expect(spy.scheduled.isEmpty)
        #expect(loan.returned == today)
    }

    @Test func changingTheDueDateMovesTheReminder() throws {
        let loan = try book.add(draft(due: 5, remind: true))
        try book.update(loan, from: draft(due: 9, remind: true))
        #expect(spy.scheduled[loan.id]?.day == today.adding(days: 8))
        #expect(spy.scheduled.count == 1)
    }

    @Test func deletingRemovesTheLoanAndItsReminder() throws {
        let loan = try book.add(draft(due: 5, remind: true))
        try book.delete(loan)
        #expect(spy.scheduled.isEmpty)
        #expect(try storedLoans().isEmpty)
    }

    @Test func sectionsSortAndSearch() throws {
        try book.add(draft("Tent"))
        try book.add(draft("Drill", due: 9))
        try book.add(draft("Stove", due: 1))
        let back = try book.add(draft("Ladder", due: 2))
        try book.markReturned(back)

        let all = LoanSections(try storedLoans())
        #expect(all.out.map(\.item) == ["Stove", "Drill", "Tent"])
        #expect(all.returned.map(\.item) == ["Ladder"])
        #expect(LoanSections(try storedLoans(), search: "dri").out.map(\.item) == ["Drill"])
        #expect(LoanSections(try storedLoans(), search: "JORDAN").out.count == 3)
    }

    @Test func csvQuotesAndDefusesFormulas() throws {
        #expect(LoanCSV.field("Drill") == "Drill")
        #expect(LoanCSV.field("6\" clamp, blue") == "\"6\"\" clamp, blue\"")
        #expect(LoanCSV.field("=SUM(A1)") == "'=SUM(A1)")
        try book.add(draft("Drill", due: 2))
        #expect(LoanCSV.text(for: try storedLoans())
            == "item,borrower,lent,due,returned,note\nDrill,Jordan,2026-12-22,2026-12-24,,\n")
    }
}
