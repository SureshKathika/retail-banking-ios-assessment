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
            Text(account.balance, format: .currency(code: "INR"))
        }
    }
}
