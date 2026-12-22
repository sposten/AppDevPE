import Foundation

/// Decides when to remind, without touching the notification system.
nonisolated struct ReminderPlan: Equatable, Sendable {
    let day: CalendarDay
    let isDayBefore: Bool

    static let hour = 9

    /// 9 a.m. the day before it's due, or 9 a.m. on the day if that's all
    /// that's left. Nil when both moments have already passed.
    init?(due: CalendarDay, now: Date, calendar: Calendar = .current) {
        let today = CalendarDay(now, calendar: calendar)
        let hourNow = calendar.component(.hour, from: now)
        let earliest = hourNow < Self.hour ? today : today.adding(days: 1)

        let dayBefore = due.adding(days: -1)
        if dayBefore >= earliest {
            day = dayBefore
            isDayBefore = true
        } else if due >= earliest {
            day = due
            isDayBefore = false
        } else {
            return nil
        }
    }

    /// No time zone on purpose: 9 a.m. means 9 a.m. wherever the phone is.
    var components: DateComponents {
        DateComponents(calendar: Calendar(identifier: .gregorian),
                       year: day.year, month: day.month, day: day.day, hour: Self.hour)
    }
}
