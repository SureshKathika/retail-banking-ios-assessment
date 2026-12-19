//
//  RetailBankingAppApp.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import SwiftUI

@main
struct RetailBankingAppApp: App {
    var body: some Scene {
        WindowGroup {
            LoginView(viewModel: LoginViewModel(loginUseCase: LoginUseCase(), session: LoginSessionManager()))
        }
    }
}
