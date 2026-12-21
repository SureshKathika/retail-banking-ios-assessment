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
            Text(account.id)
            Spacer()
            Text(String(format: "%.2f", account.balance as CVarArg))
        }
    }
}
