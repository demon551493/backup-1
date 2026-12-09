import Foundation

struct Person: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let handle: String
    let initials: String
}

struct Transaction: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let amount: Decimal
    let isIncoming: Bool
    let date: Date
}
