//
//  PaymentsView.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 21/12/26.
//

import SwiftUI

struct PaymentsView: View {
    var body: some View {
       NavigationStack {
           List {
               Section {
                   Label("Scan to pay", systemImage: "qrcode.viewfinder")
                   Label("Pay by card", systemImage: "creditcard")
                   Label("Pay by bank transfer", systemImage: "arrow.2.circlepath.circle")
               }
           }
           .navigationTitle("Payments")
        }
    }
}

#Preview {
    PaymentsView()
}
