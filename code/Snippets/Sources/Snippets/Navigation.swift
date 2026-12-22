import SwiftUI

struct Trail: Identifiable, Hashable {
    let id: Int
    let name: String
    let miles: Double
}

struct TrailList: View {
    let trails = [
        Trail(id: 1, name: "Creek Loop", miles: 2.4),
        Trail(id: 2, name: "Ridge Path", miles: 6.1),
    ]

    var body: some View {
        NavigationStack {
            List(trails) { trail in
                NavigationLink(trail.name, value: trail)
            }
            .navigationTitle("Trails")
            .navigationDestination(for: Trail.self) { trail in
                Text("\(trail.miles, format: .number) miles")
                    .navigationTitle(trail.name)
            }
        }
    }
}
