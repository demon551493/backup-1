import Foundation

@MainActor
final class WalletStore: ObservableObject {
    @Published var balance: Decimal = 2842.31
    @Published var transactions: [Transaction] = [
        Transaction(title: "Maya Chen", subtitle: "Lunch · Today", amount: 24.50, isIncoming: true, date: .now),
        Transaction(title: "Coffee House", subtitle: "Purchase · Today", amount: 6.75, isIncoming: false, date: .now.addingTimeInterval(-3600)),
        Transaction(title: "Alex Rivera", subtitle: "Movie tickets · Yesterday", amount: 32.00, isIncoming: false, date: .now.addingTimeInterval(-86400)),
        Transaction(title: "Jordan Lee", subtitle: "Payment received · Monday", amount: 125.00, isIncoming: true, date: .now.addingTimeInterval(-259200))
    ]

    let people = [
        Person(name: "Maya Chen", handle: "$mayac", initials: "MC"),
        Person(name: "Alex Rivera", handle: "$alexr", initials: "AR"),
        Person(name: "Jordan Lee", handle: "$jordan", initials: "JL"),
        Person(name: "Sam Wilson", handle: "$samw", initials: "SW")
    ]

    func send(_ amount: Decimal, to person: Person, note: String) {
        guard amount > 0, amount <= balance else { return }
        balance -= amount
        transactions.insert(Transaction(title: person.name, subtitle: note.isEmpty ? "Payment sent · Just now" : note + " · Just now", amount: amount, isIncoming: false, date: .now), at: 0)
    }

    func addFunds(_ amount: Decimal) {
        guard amount > 0 else { return }
        balance += amount
        transactions.insert(Transaction(title: "Added to balance", subtitle: "Demo transfer · Just now", amount: amount, isIncoming: true, date: .now), at: 0)
    }
}
