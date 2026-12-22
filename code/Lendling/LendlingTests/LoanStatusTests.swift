import Foundation
import Testing
@testable import Lendling

struct LoanStatusTests {
    let today = CalendarDay(year: 2026, month: 12, day: 22)

    @Test(arguments: [
        (-4, LoanStatus.overdue(days: 4)),
        (-1, .overdue(days: 1)),
        (0, .dueSoon(days: 0)),
        (3, .dueSoon(days: 3)),
        (4, .dueLater(days: 4)),
    ])
    func dueDateDecidesStatus(offset: Int, expected: LoanStatus) {
        let status = LoanStatus(due: today.adding(days: offset), returned: nil, today: today)
        #expect(status == expected)
    }

    @Test func noDueDateIsJustOut() {
        #expect(LoanStatus(due: nil, returned: nil, today: today) == .out)
    }

    @Test func returnedWinsOverOverdue() {
        let status = LoanStatus(due: today.adding(days: -9), returned: today, today: today)
        #expect(status == .returned)
    }

    @Test func everyStatusHasItsOwnSymbol() {
        let all: [LoanStatus] = [.out, .dueLater(days: 9), .dueSoon(days: 1), .overdue(days: 1), .returned]
        #expect(Set(all.map(\.symbol)).count == all.count)
    }
}
