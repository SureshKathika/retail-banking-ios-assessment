//
//  MainTabView.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 21/12/26.
//

import SwiftUI

struct MainTabView: View {
    let container: AppContainer
    let session: LoginSessionManager
    @State private var homeViewModel: HomeViewModel
    
    init(container: AppContainer, session: LoginSessionManager, homeViewModel: HomeViewModel) {
        self.container = container
        self.session = session
        _homeViewModel = State(initialValue: HomeViewModel(fetchUserUseCase: container.fetchUserUseCase, fetchAccountsUseCase: container.fetchAccountsUseCase))
    }
    
    var body: some View {
        TabView {
            HomeView(viewModel: HomeViewModel(
                fetchUserUseCase: container.fetchUserUseCase,
                fetchAccountsUseCase: container.fetchAccountsUseCase
            )
            )
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            Text("Payments")
                .tabItem {
                    Label("Payments", systemImage: "qrcode.viewfinder")
                }
            Text("Cards")
                .tabItem {
                    Label("Cards", systemImage: "creditcard.fill")
                }
            ProfileView(session: session, userName: homeViewModel.user?.name ?? "Unknown")
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle.fill")
                }
        }
        .task {
            await homeViewModel.load()
        }
    }
}

#Preview {
    MainTabView(container: AppContainer(), session: LoginSessionManager(), homeViewModel: HomeViewModel(fetchUserUseCase: AppContainer().fetchUserUseCase, fetchAccountsUseCase: AppContainer().fetchAccountsUseCase))
}
