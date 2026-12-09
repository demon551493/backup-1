import SwiftUI

struct MainView: View {
    @EnvironmentObject var store: WalletStore
    @State private var tab = 0

    var body: some View {
        TabView(selection: $tab) {
            HomeView().tag(0).tabItem { Label("Home", systemImage: "house.fill") }
            SendView().tag(1).tabItem { Label("Send", systemImage: "arrow.up.right") }
            ActivityView().tag(2).tabItem { Label("Activity", systemImage: "clock.fill") }
            ProfileView().tag(3).tabItem { Label("Profile", systemImage: "person.fill") }
        }
        .tint(.green)
    }
}

struct HomeView: View {
    @EnvironmentObject var store: WalletStore
    @State private var showingAddFunds = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    Text("POCKET")
                        .font(.headline).foregroundStyle(.secondary)
                    Text(store.balance, format: .currency(code: "USD"))
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                    Text("Demo balance")
                        .foregroundStyle(.secondary)

                    HStack(spacing: 12) {
                        NavigationLink(destination: SendView()) {
                            ActionButton(title: "Send", icon: "arrow.up.right")
                        }
                        Button { showingAddFunds = true } label: {
                            ActionButton(title: "Add", icon: "plus")
                        }
                    }

                    Text("Recent activity")
                        .font(.title3.bold())
                    ForEach(store.transactions.prefix(5)) { item in
                        TransactionRow(item: item)
                    }
                }
                .padding()
            }
            .navigationTitle("Wallet")
        }
        .sheet(isPresented: $showingAddFunds) { AddFundsView() }
    }
}

struct ActionButton: View {
    let title: String
    let icon: String
    var body: some View {
        Label(title, systemImage: icon)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.green.opacity(0.12))
            .foregroundStyle(.green)
            .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

struct SendView: View {
    @EnvironmentObject var store: WalletStore
    @State private var selectedPerson: Person?
    @State private var amount = ""
    @State private var note = ""
    @State private var sent = false

    var body: some View {
        NavigationStack {
            Form {
                Section("People") {
                    ForEach(store.people) { person in
                        Button { selectedPerson = person } label: {
                            HStack {
                                Circle().fill(.green.opacity(0.15)).frame(width: 44)
                                    .overlay(Text(person.initials).bold())
                                VStack(alignment: .leading) {
                                    Text(person.name).foregroundStyle(.primary)
                                    Text(person.handle).foregroundStyle(.secondary)
                                }
                                Spacer()
                                if selectedPerson == person { Image(systemName: "checkmark.circle.fill").foregroundStyle(.green) }
                            }
                        }
                    }
                }
                Section("Amount") {
                    TextField("0.00", text: $amount).keyboardType(.decimalPad)
                    TextField("Note", text: $note)
                }
                Button("Send demo payment") { send() }
                    .disabled(selectedPerson == nil || Decimal(string: amount) == nil)
            }
            .navigationTitle("Send")
            .alert("Payment sent", isPresented: $sent) { Button("OK") {} }
        }
    }

    private func send() {
        guard let person = selectedPerson, let value = Decimal(string: amount) else { return }
        store.send(value, to: person, note: note)
        amount = ""; note = ""; selectedPerson = nil; sent = true
    }
}

struct ActivityView: View {
    @EnvironmentObject var store: WalletStore
    var body: some View {
        NavigationStack {
            List(store.transactions) { item in TransactionRow(item: item) }
                .navigationTitle("Activity")
        }
    }
}

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            List {
                Section { Label("Security", systemImage: "lock.fill"); Label("Privacy", systemImage: "hand.raised.fill") }
                Section { Label("Support", systemImage: "questionmark.circle.fill") }
            }
            .navigationTitle("Profile")
        }
    }
}

struct AddFundsView: View {
    @EnvironmentObject var store: WalletStore
    @Environment([.dismiss) var dismiss
    @State private var amount = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("Amount", text: $amount).keyboardType(.decimalPad)
                Button("Add demo funds") {
                    if let value = Decimal(string: amount) { store.addFunds(value) }
                    dismiss()
                }
            }
            .navigationTitle("Add funds")
        }
    }
}

struct TransactionRow: View {
    let item: Transaction
    var body: some View {
        HStack {
            Circle().fill(item.isIncoming ? Color.green.opacity(0.15) : Color.gray.opacity(0.12))
                .frame(width: 44, height: 44)
                .overlay(Image(systemName: item.isIncoming ? "arrow.down.left" : "arrow.up.right").foregroundStyle(item.isIncoming ? .green : .primary))
            VStack(alignment: .leading) {
                Text(item.title).font(.headline)
                Text(item.subtitle).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Text((item.isIncoming ? "+" : "-") + item.amount.formatted(.currency(code: "USD")))
                .font(.headline).foregroundStyle(item.isIncoming ? .green : .primary)
        }
        .padding(.vertical, 4)
    }
}
