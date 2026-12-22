import SwiftUI

struct LoanDetailView: View {
    let book: LoanBook
    let loan: Loan
    let today: CalendarDay
    let onDelete: () -> Void

    @State private var isEditing = false
    @State private var isConfirmingDelete = false
    @State private var failed = false

    var body: some View {
        List {
            Section {
                LabeledContent("Who has it", value: loan.borrower)
                LabeledContent("Lent", value: loan.lent.displayText)
                if let due = loan.due {
                    LabeledContent("Due back", value: due.displayText)
                }
                if let returned = loan.returned {
                    LabeledContent("Returned", value: returned.displayText)
                }
                StatusBadge(status: loan.status(on: today))
            }
            if !loan.note.isEmpty {
                Section("Note") { Text(loan.note) }
            }
            Section {
                if loan.returned == nil {
                    Button("Mark as returned", systemImage: "checkmark.circle") {
                        attempt { try book.markReturned(loan) }
                    }
                } else {
                    Button("Still out after all", systemImage: "arrow.uturn.backward") {
                        attempt { try book.markOut(loan) }
                    }
                }
                Button("Delete loan", systemImage: "trash", role: .destructive) {
                    isConfirmingDelete = true
                }
                .confirmationDialog("Delete this loan?", isPresented: $isConfirmingDelete,
                                    titleVisibility: .visible) {
                    Button("Delete", role: .destructive) {
                        attempt {
                            try book.delete(loan)
                            onDelete()
                        }
                    }
                } message: {
                    Text("This removes the record for good. It can't be undone.")
                }
            }
        }
        .navigationTitle(loan.item)
        .toolbar {
            Button("Edit") { isEditing = true }
        }
        .sheet(isPresented: $isEditing) {
            LoanFormView(book: book, loan: loan, today: today)
        }
        .alert("That didn't save", isPresented: $failed) {
        } message: {
            Text("Nothing was changed. Check that your phone has free space, then try again.")
        }
    }

    private func attempt(_ change: () throws -> Void) {
        do { try change() } catch { failed = true }
    }
}

extension CalendarDay {
    var displayText: String {
        date().formatted(date: .abbreviated, time: .omitted)
    }
}
