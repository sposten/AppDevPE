import Foundation
import Testing
@testable import Lendling

struct ReminderPlanTests {
    let calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "America/New_York")!
        return calendar
    }()

    func moment(day: Int, hour: Int) -> Date {
        calendar.date(from: DateComponents(year: 2026, month: 12, day: day, hour: hour))!
    }

    let due = CalendarDay(year: 2026, month: 12, day: 24)

    @Test func plentyOfNoticeMeansTheDayBefore() throws {
        let plan = try #require(ReminderPlan(due: due, now: moment(day: 20, hour: 15), calendar: calendar))
        #expect(plan.day.iso == "2026-12-23")
        #expect(plan.isDayBefore)
        #expect(plan.components.hour == 9)
        #expect(plan.components.timeZone == nil)
    }

    @Test func tooLateForTheDayBeforeFallsBackToTheDay() throws {
        let plan = try #require(ReminderPlan(due: due, now: moment(day: 23, hour: 9), calendar: calendar))
        #expect(plan.day == due)
        #expect(!plan.isDayBefore)
    }

    @Test func bothMomentsGoneMeansNoReminder() {
        #expect(ReminderPlan(due: due, now: moment(day: 24, hour: 9), calendar: calendar) == nil)
    }
}
