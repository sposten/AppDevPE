import Foundation
import UserNotifications

/// The app talks to this protocol, so tests can listen in on it.
protocol ReminderScheduling {
    func requestPermission() async -> Bool
    func schedule(id: UUID, item: String, borrower: String, plan: ReminderPlan)
    func cancel(id: UUID)
}

struct NotificationReminderScheduler: ReminderScheduling {
    private var center: UNUserNotificationCenter { .current() }

    func requestPermission() async -> Bool {
        do {
            return try await center.requestAuthorization(options: [.alert, .sound])
        } catch {
            return false
        }
    }

    func schedule(id: UUID, item: String, borrower: String, plan: ReminderPlan) {
        let content = UNMutableNotificationContent()
        content.title = String(localized: "\(item) is due back")
        content.body = plan.isDayBefore
            ? String(localized: "\(borrower) is due to return it tomorrow.")
            : String(localized: "\(borrower) is due to return it today.")
        content.sound = .default

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: plan.components, repeats: false)
        // Reusing the loan's id replaces any earlier reminder for it.
        center.add(UNNotificationRequest(
            identifier: id.uuidString, content: content, trigger: trigger))
    }

    func cancel(id: UUID) {
        center.removePendingNotificationRequests(withIdentifiers: [id.uuidString])
    }
}

/// Used by UI tests: grants permission and schedules nothing.
struct SilentReminderScheduler: ReminderScheduling {
    func requestPermission() async -> Bool { true }
    func schedule(id: UUID, item: String, borrower: String, plan: ReminderPlan) {}
    func cancel(id: UUID) {}
}
