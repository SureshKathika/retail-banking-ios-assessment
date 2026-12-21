//
//  HomeViewModel.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation
import Observation

@Observable
final class HomeViewModel {
    var lastUpdated: Date?
    var user: User?
    var accounts: [Account] = []
    var isLoading: Bool = false
    var errorMsg: String?
    
    private let fetchUserUseCase: FetchUserUseCase
    private let fetchAccountsUseCase: FetchAccountsUseCase
    
    init(fetchUserUseCase: FetchUserUseCase, fetchAccountsUseCase: FetchAccountsUseCase) {
        self.fetchUserUseCase = fetchUserUseCase
       self.fetchAccountsUseCase = fetchAccountsUseCase
    }
    
    @MainActor
    func load() async {
        isLoading = true
        errorMsg = nil
        do {
            user = try await fetchUserUseCase.fetchUser()
            accounts = fetchAccountsUseCase.fetchAccounts()
            lastUpdated = Date()
            isLoading = false
        } catch {
            errorMsg = "Could not load your details"
            
        }
        isLoading = false
    }
    
    @MainActor
    func refresh() async {
        do {
            let newUser = try await fetchUserUseCase.fetchUser()
            user = newUser
            accounts = fetchAccountsUseCase.fetchAccounts()
            lastUpdated = Date()
            errorMsg = nil
        } catch {
            print("Not able to refresh")
            
        }
    }
}
