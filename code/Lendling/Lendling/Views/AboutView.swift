import SwiftUI

struct AboutView: View {
    let csv: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section("Your data") {
                    Text("Loans stay on this device. Lendling has no account, no ads and no tracking.")
                    ShareLink("Export as a spreadsheet",
                              item: LoanExportFile(csv: csv),
                              preview: SharePreview("Lendling loans"))
                }
                Section("Help") {
                    Link("Privacy policy", destination: URL(string: "https://example.com/lendling/privacy")!)
                    Link("Support", destination: URL(string: "https://example.com/lendling/support")!)
                }
                Section {
                    LabeledContent("Version", value: Self.version)
                }
            }
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    private static let version: String = {
        let info = Bundle.main.infoDictionary
        let short = info?["CFBundleShortVersionString"] as? String ?? "?"
        let build = info?["CFBundleVersion"] as? String ?? "?"
        return "\(short) (\(build))"
    }()
}
