import SwiftUI

struct LoanRow: View {
    let loan: Loan
    let today: CalendarDay

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(loan.item)
                .font(.headline)
            Text(loan.borrower)
                .font(.subheadline)
            StatusBadge(status: loan.status(on: today))
        }
        .padding(.vertical, 4)
        .alignmentGuide(.listRowSeparatorLeading) { $0[.leading] }
        // VoiceOver reads the row as one sentence, not three stops.
        .accessibilityElement(children: .combine)
    }
}

/// Symbol + words + weight. Take the color away and it still works.
struct StatusBadge: View {
    let status: LoanStatus

    var body: some View {
        Label {
            Text(status.label).bold(isUrgent)
        } icon: {
            Image(systemName: status.symbol)
        }
        .font(.subheadline)
        .foregroundStyle(isUrgent ? Color("Urgent") : Color.primary)
    }

    private var isUrgent: Bool {
        if case .overdue = status { true } else { false }
    }
}

#Preview("All statuses") {
    List {
        StatusBadge(status: .out)
        StatusBadge(status: .dueLater(days: 12))
        StatusBadge(status: .dueSoon(days: 1))
        StatusBadge(status: .overdue(days: 4))
        StatusBadge(status: .returned)
    }
}
