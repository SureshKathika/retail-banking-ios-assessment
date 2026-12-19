//
//  RetailBankingAppApp.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import SwiftUI

@main
struct RetailBankingAppApp: App {
    
    @State private var session: LoginSessionManager = LoginSessionManager()
    private let container = AppContainer()
    
    var body: some Scene {
        WindowGroup {
           RootView(session: session, container: container)
        }
    }
}
