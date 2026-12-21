//
//  AccountRowView.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import SwiftUI

struct AccountRowView: View {
    let account: Account
    
    var body: some View {
        HStack {
           VStack(alignment: .leading, spacing: 5) {
               Text(account.accountType.rawValue)
                   .font(.headline)
               Text(account.maskedNumber)
                   .font(.subheadline)
                   .foregroundStyle(.secondary)
            }
            Spacer()
            Text(account.balance, format: .currency(code: "INR"))
                .font(.headline)
        }
        .accessibilityElement(children: .combine)
    }
}
