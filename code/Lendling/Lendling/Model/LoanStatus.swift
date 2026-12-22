import Foundation

nonisolated enum LoanStatus: Equatable, Sendable {
    case out
    case dueLater(days: Int)
    case dueSoon(days: Int)
    case overdue(days: Int)
    case returned

    static let soonWindow = 3

    init(due: CalendarDay?, returned: CalendarDay?, today: CalendarDay) {
        if returned != nil {
            self = .returned
            return
        }
        guard let due else {
            self = .out
            return
        }
        let days = today.days(until: due)
        if days < 0 {
            self = .overdue(days: -days)
        } else if days <= Self.soonWindow {
            self = .dueSoon(days: days)
        } else {
            self = .dueLater(days: days)
        }
    }

    /// Always shown next to the symbol, so color is never the only cue.
    var label: LocalizedStringResource {
        switch self {
        case .out: "Out"
        case .dueLater(let days): "Due in \(days) days"
        case .dueSoon(0): "Due today"
        case .dueSoon(1): "Due tomorrow"
        case .dueSoon(let days): "Due in \(days) days"
        case .overdue(1): "Overdue by 1 day"
        case .overdue(let days): "Overdue by \(days) days"
        case .returned: "Returned"
        }
    }

    var symbol: String {
        switch self {
        case .out: "arrow.up.right"
        case .dueLater: "calendar"
        case .dueSoon: "clock"
        case .overdue: "exclamationmark.triangle.fill"
        case .returned: "checkmark.circle"
        }
    }
}
