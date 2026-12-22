import Foundation
import SwiftData

@Model
final class Loan {
    @Attribute(.unique) var id: UUID
    var item: String
    var borrower: String
    var note: String
    var wantsReminder: Bool

    // Days are stored as integers such as 20261224, so they sort in the
    // database and never shift between time zones. See CalendarDay.
    var lentKey: Int
    var dueKey: Int?
    var returnedKey: Int?

    init(id: UUID = UUID(), draft: LoanDraft) {
        self.id = id
        item = draft.trimmedItem
        borrower = draft.trimmedBorrower
        note = draft.note
        wantsReminder = draft.wantsReminder && draft.due != nil
        lentKey = draft.lent.key
        dueKey = draft.due?.key
    }

    var lent: CalendarDay { CalendarDay(key: lentKey) }
    var due: CalendarDay? { dueKey.map(CalendarDay.init(key:)) }
    var returned: CalendarDay? { returnedKey.map(CalendarDay.init(key:)) }

    func status(on today: CalendarDay) -> LoanStatus {
        LoanStatus(due: due, returned: returned, today: today)
    }
}
