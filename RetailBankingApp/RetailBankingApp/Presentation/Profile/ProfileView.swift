//
//  ProfileView.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 21/12/26.
//

import SwiftUI

struct ProfileView: View {
    let session: LoginSessionManager
    let userName: String
    
    var body: some View {
       NavigationStack {
            List {
                Section("Account") {
                    Text(userName)
                }
                Section {
                    Button("Logout") {
                        session.logOutUser()
                    }
                }
           }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView(session: LoginSessionManager(), userName: "Test User")
}
