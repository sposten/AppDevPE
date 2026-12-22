import Foundation
import Testing
@testable import Lendling

struct CalendarDayTests {
    func calendar(_ zone: String) -> Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: zone)!
        return calendar
    }

    @Test func keyRoundTrips() {
        let day = CalendarDay(year: 2026, month: 12, day: 24)
        #expect(day.key == 20261224)
        #expect(CalendarDay(key: 20261224) == day)
        #expect(day.iso == "2026-12-24")
    }

    @Test func sameInstantIsADifferentDayInTokyo() {
        // 8 p.m. on December 24 in New York.
        let instant = Date(timeIntervalSince1970: 1_798_160_400)
        #expect(CalendarDay(instant, calendar: calendar("America/New_York")).iso == "2026-12-24")
        #expect(CalendarDay(instant, calendar: calendar("Asia/Tokyo")).iso == "2026-12-25")
    }

    @Test(arguments: ["America/New_York", "Asia/Tokyo", "Pacific/Apia", "America/Sao_Paulo"])
    func dayToDateAndBackNeverMoves(zone: String) {
        let calendar = calendar(zone)
        var day = CalendarDay(year: 2026, month: 1, day: 1)
        for _ in 0..<365 {
            #expect(CalendarDay(day.date(calendar: calendar), calendar: calendar) == day)
            day = day.adding(days: 1)
        }
        #expect(day == CalendarDay(year: 2027, month: 1, day: 1))
    }

    @Test func daysUntilCrossesClockChangesAndLeapDays() {
        let beforeSpring = CalendarDay(year: 2026, month: 3, day: 7)
        #expect(beforeSpring.days(until: CalendarDay(year: 2026, month: 3, day: 9)) == 2)
        let leap = CalendarDay(year: 2028, month: 2, day: 28)
        #expect(leap.days(until: CalendarDay(year: 2028, month: 3, day: 1)) == 2)
        #expect(leap.days(until: CalendarDay(year: 2028, month: 2, day: 27)) == -1)
    }
}
