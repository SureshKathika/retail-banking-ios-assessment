//
//  LoginView.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import SwiftUI

struct LoginView: View {
    @State var viewModel: LoginViewModel
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Retail Banking")
                .font(.largeTitle)
                .bold()
            
            TextField("Username", text: $viewModel.username)
                .textFieldStyle(.roundedBorder)
            
            SecureField("Password", text: $viewModel.password)
                .textFieldStyle(.roundedBorder)
            
            if let errorMsg = viewModel.errorMsg {
                Text(errorMsg)
                    .italic()
                    .foregroundStyle(.red)
            }
            
            Button("Login") {
                viewModel.login()
            }
            .buttonBorderShape(.capsule)
        }
    }
}

#Preview {
    LoginView(viewModel: LoginViewModel(loginUseCase: LoginUseCase(), session: LoginSessionManager()))
}
