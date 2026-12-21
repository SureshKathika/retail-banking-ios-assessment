//
//  ProfileView.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 21/12/26.
//

import SwiftUI

struct ProfileView: View {
    let session: LoginSessionManager
    
    var body: some View {
       NavigationStack {
            List {
                Section("Account") {
                    Text("testuser")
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
    ProfileView(session: LoginSessionManager())
}
