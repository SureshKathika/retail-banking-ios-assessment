//
//  CardsView.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 21/12/26.
//

import SwiftUI

struct CardsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("My Cards") {
                    cardRow(name: "DebitCard", number: "**** 1234 5678", status: "Active")
                    cardRow(name: "CreditCard", number: "**** 2345 6789", status: "Active")
                    cardRow(name: "DebitCard", number: "**** 3456 7890", status: "Active")
                }
            }
            .navigationTitle("Cards")
        }
    }
    
    private func cardRow(name: String, number: String, status: String) -> some View {
        HStack(spacing: 16) {
           Image(systemName: "credcard.fill")
                .foregroundStyle(.tint)
            VStack(alignment: .leading,spacing: 5) {
                Text(name).font(.headline)
                Text(number)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .accessibilityElement(children: .combine)
        }
    }
}

#Preview {
    CardsView()
}
