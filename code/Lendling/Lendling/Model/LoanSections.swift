import Foundation

/// Splits, searches and sorts the list. Plain data in, plain data out.
struct LoanSections {
    let out: [Loan]
    let returned: [Loan]

    init(_ loans: [Loan], search: String = "") {
        let query = search.trimmingCharacters(in: .whitespaces)
        let matches = query.isEmpty ? loans : loans.filter {
            $0.item.localizedStandardContains(query)
                || $0.borrower.localizedStandardContains(query)
        }
        // Earliest due date first; loans with no due date go last.
        out = matches.filter { $0.returnedKey == nil }.sorted {
            ($0.dueKey ?? .max, $0.lentKey, $0.item) < ($1.dueKey ?? .max, $1.lentKey, $1.item)
        }
        returned = matches.filter { $0.returnedKey != nil }.sorted {
            ($0.returnedKey ?? 0) > ($1.returnedKey ?? 0)
        }
    }
}
