//
//  RootView.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import SwiftUI

struct RootView: View {
    
    var session: LoginSessionManager
    let container: AppContainer
    
    var body: some View {
        Group {
            if session.isUserLoggedIn {
                MainTabView(container: container, session: session, homeViewModel: HomeViewModel(fetchUserUseCase: container.fetchUserUseCase, fetchAccountsUseCase: container.fetchAccountsUseCase))
            } else {
                LoginView(viewModel: LoginViewModel(loginUseCase: container.loginUseCase, session: session))
            }
        }
    }
    
}
