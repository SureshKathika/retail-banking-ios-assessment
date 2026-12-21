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
    @State private var showLogOutAlert: Bool = false
    
    var body: some View {
       NavigationStack {
            List {
                Section("Account") {
                    Text(userName)
                }
                Section {
                    Button("Logout") {
                        showLogOutAlert.toggle()
                    }
                }
           }
            .navigationTitle("Profile")
            .alert("Really wanted to logout?",
                   isPresented: $showLogOutAlert){
                Button("Cancel", role: .cancel) {}
                Button("Logout", role: .destructive) {
                    session.logOutUser()
                }
            }
          
        }
    }
}

#Preview {
    ProfileView(session: LoginSessionManager(), userName: "Test User")
}
