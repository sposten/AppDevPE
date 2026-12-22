import SwiftData
import SwiftUI

struct LoanListView: View {
    let book: LoanBook
    let today: CalendarDay
    @Binding var selection: Loan?

    @Query private var loans: [Loan]
    @State private var search = ""
    @State private var isAdding = false
    @State private var isShowingAbout = false

    var body: some View {
        let sections = LoanSections(loans, search: search)
        List(selection: $selection) {
            if !sections.out.isEmpty {
                Section {
                    ForEach(sections.out) { loan in
                        LoanRow(loan: loan, today: today).tag(loan)
                    }
                } header: {
                    // The default gray header missed the contrast audit.
                    Text("Out").foregroundStyle(Color.primary)
                }
            }
            if !sections.returned.isEmpty {
                Section {
                    ForEach(sections.returned) { loan in
                        LoanRow(loan: loan, today: today).tag(loan)
                    }
                } header: {
                    // The default gray header missed the contrast audit.
                    Text("Returned").foregroundStyle(Color.primary)
                }
            }
        }
        .overlay {
            if loans.isEmpty {
                ContentUnavailableView {
                    Label("Nothing is out", systemImage: "shippingbox")
                } description: {
                    Text("Lend something? Add it here so you remember who has it.")
                } actions: {
                    Button("Add a loan") { isAdding = true }
                        .buttonStyle(.borderedProminent)
                }
            } else if sections.out.isEmpty && sections.returned.isEmpty {
                ContentUnavailableView.search(text: search)
            }
        }
        .navigationTitle("Lendling")
        .searchable(text: $search, prompt: "Item or person")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("About", systemImage: "info.circle") { isShowingAbout = true }
            }
            ToolbarItem(placement: .primaryAction) {
                Button("Add loan", systemImage: "plus") { isAdding = true }
            }
        }
        .sheet(isPresented: $isAdding) {
            LoanFormView(book: book, loan: nil, today: today)
        }
        .sheet(isPresented: $isShowingAbout) {
            AboutView(csv: LoanCSV.text(for: sections.out + sections.returned))
        }
    }
}
