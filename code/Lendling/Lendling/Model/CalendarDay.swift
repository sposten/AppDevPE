import Foundation

/// A day on the calendar, with no time and no time zone.
///
/// "Due December 24" should still say December 24 after a flight to Tokyo.
/// A `Date` is an instant, so it can't promise that. This can.
nonisolated struct CalendarDay: Hashable, Comparable, Codable, Sendable {
    let year: Int
    let month: Int
    let day: Int

    init(year: Int, month: Int, day: Int) {
        self.year = year
        self.month = month
        self.day = day
    }

    /// The day that `date` falls on for someone using `calendar`.
    init(_ date: Date, calendar: Calendar = .current) {
        let gregorian = Self.gregorian(matching: calendar)
        let parts = gregorian.dateComponents([.year, .month, .day], from: date)
        self.init(year: parts.year!, month: parts.month!, day: parts.day!)
    }

    /// 20261224 for December 24, 2026. Sorts correctly and stores as an Int.
    var key: Int { year * 10_000 + month * 100 + day }

    init(key: Int) {
        self.init(year: key / 10_000, month: key / 100 % 100, day: key % 100)
    }

    static func < (lhs: CalendarDay, rhs: CalendarDay) -> Bool {
        lhs.key < rhs.key
    }

    /// Noon is safe to use as a stand-in: clock changes happen near midnight.
    func date(calendar: Calendar = .current) -> Date {
        let gregorian = Self.gregorian(matching: calendar)
        let parts = DateComponents(year: year, month: month, day: day, hour: 12)
        return gregorian.date(from: parts)!
    }

    func adding(days: Int) -> CalendarDay {
        let calendar = Self.utc
        let moved = calendar.date(byAdding: .day, value: days, to: date(calendar: calendar))!
        return CalendarDay(moved, calendar: calendar)
    }

    /// Whole days from `self` to `other`. Negative if `other` is earlier.
    func days(until other: CalendarDay) -> Int {
        let calendar = Self.utc
        return calendar.dateComponents(
            [.day], from: date(calendar: calendar), to: other.date(calendar: calendar)
        ).day!
    }

    var iso: String {
        String(format: "%04d-%02d-%02d", year, month, day)
    }

    private static let utc: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        return calendar
    }()

    private static func gregorian(matching calendar: Calendar) -> Calendar {
        var gregorian = Calendar(identifier: .gregorian)
        gregorian.timeZone = calendar.timeZone
        return gregorian
    }
}
