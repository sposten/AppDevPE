import CoreTransferable
import Foundation
import UniformTypeIdentifiers

nonisolated enum LoanCSV {
    static let header = "item,borrower,lent,due,returned,note"

    /// Quotes a field when it needs it, and defuses text that a spreadsheet
    /// would run as a formula.
    static func field(_ raw: String) -> String {
        var text = raw
        if let first = text.first, "=+-@".contains(first) { text = "'" + text }
        guard text.contains(where: { ",\"\n\r".contains($0) }) else { return text }
        return "\"" + text.replacingOccurrences(of: "\"", with: "\"\"") + "\""
    }

    static func row(_ fields: [String]) -> String {
        fields.map(field).joined(separator: ",")
    }
}

extension LoanCSV {
    @MainActor static func text(for loans: [Loan]) -> String {
        let rows = loans.map {
            row([$0.item, $0.borrower, $0.lent.iso,
                 $0.due?.iso ?? "", $0.returned?.iso ?? "", $0.note])
        }
        return ([header] + rows).joined(separator: "\n") + "\n"
    }
}

/// Lets ShareLink hand the export to Files, Mail or any other app.
nonisolated struct LoanExportFile: Transferable {
    let csv: String

    static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(exportedContentType: .commaSeparatedText) { file in
            Data(file.csv.utf8)
        }
        .suggestedFileName("lendling-loans.csv")
    }
}
