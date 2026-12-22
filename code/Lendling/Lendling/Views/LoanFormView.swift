import SwiftUI

struct LoanFormView: View {
    let book: LoanBook
    let loan: Loan?

    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    @State private var draft: LoanDraft
    @State private var triedToSave = false
    @State private var permissionDenied = false
    @State private var failed = false

    init(book: LoanBook, loan: Loan?, today: CalendarDay) {
        self.book = book
        self.loan = loan
        _draft = State(initialValue: loan.map(LoanDraft.init(editing:)) ?? LoanDraft(today: today))
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Item", text: $draft.item)
                    TextField("Who has it", text: $draft.borrower)
                        .textContentType(.name)
                    DatePicker("Lent on", selection: $draft.lentDate, displayedComponents: .date)
                }
                Section {
                    Toggle("Has a return date", isOn: $draft.hasDueDate)
                    if draft.due != nil {
                        DatePicker("Due back", selection: $draft.dueDate, displayedComponents: .date)
                        Toggle("Remind me the day before", isOn: $draft.wantsReminder)
                    }
                } footer: {
                    if permissionDenied {
                        Text("Notifications are off for Lendling. You can turn them on in Settings.")
                    }
                }
                if permissionDenied {
                    Button("Open Settings") {
                        openURL(URL(string: UIApplication.openNotificationSettingsURLString)!)
                    }
                }
                Section("Note") {
                    TextField("Anything worth remembering", text: $draft.note, axis: .vertical)
                }
                if triedToSave, !draft.problems.isEmpty {
                    Section("Fix this first") {
                        ForEach(draft.problems, id: \.self) { problem in
                            Label {
                                Text(problem.message)
                            } icon: {
                                Image(systemName: "exclamationmark.circle")
                            }
                        }
                    }
                }
            }
            .navigationTitle(loan == nil ? "New loan" : "Edit loan")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                }
            }
            .onChange(of: draft.wantsReminder) { _, wants in
                if wants { askPermission() }
            }
            .alert("That didn't save", isPresented: $failed) {
            } message: {
                Text("Nothing was changed. Check that your phone has free space, then try again.")
            }
        }
    }

    /// Asked only when the person turns a reminder on, never at launch.
    private func askPermission() {
        Task {
            let granted = await book.reminders.requestPermission()
            permissionDenied = !granted
            if !granted { draft.wantsReminder = false }
        }
    }

    private func save() {
        triedToSave = true
        guard draft.problems.isEmpty else { return }
        do {
            if let loan {
                try book.update(loan, from: draft)
            } else {
                try book.add(draft)
            }
            dismiss()
        } catch {
            failed = true
        }
    }
}

/// DatePicker speaks Date; the draft speaks CalendarDay. Translate here.
extension LoanDraft {
    var lentDate: Date {
        get { lent.date() }
        set { lent = CalendarDay(newValue) }
    }

    var dueDate: Date {
        get { (due ?? lent).date() }
        set { due = CalendarDay(newValue) }
    }

    var hasDueDate: Bool {
        get { due != nil }
        set {
            due = newValue ? lent.adding(days: 14) : nil
            if !newValue { wantsReminder = false }
        }
    }
}
