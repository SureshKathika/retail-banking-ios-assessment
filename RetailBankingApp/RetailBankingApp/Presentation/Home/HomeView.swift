//
//  HomeView.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import SwiftUI

struct HomeView: View {
    @State var viewModel: HomeViewModel
    
    var body: some View {
        NavigationStack {
            Group{
                if viewModel.isLoading {
                    ProgressView()
                } else if let errMsg = viewModel.errorMsg{
                    Text(errMsg)
                        .foregroundStyle(.red)
                } else {
                    List {
                        if let user = viewModel.user {
                            Section("Welcome") {
                                Text("Hello, \(user.name)")
                                Text(user.email)
                            }
                        }
                        Section("Accounts") {
                            ForEach(viewModel.accounts) { account in
                                AccountRowView(account: account)
//                                HStack {
//                                    Text(account.name)
//                                    Spacer()
//                                    Text(String(format: "%.2f", account.balance))
//                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Home")
        }
        .task {
            await viewModel.load()
        }
    }
}

#Preview {
    let container = AppContainer()
    return HomeView(
        viewModel: HomeViewModel(fetchUserUseCase: container.fetchUserUseCase, fetchAccountsUseCase: container.fetchAccountsUseCase
                                ))
}
