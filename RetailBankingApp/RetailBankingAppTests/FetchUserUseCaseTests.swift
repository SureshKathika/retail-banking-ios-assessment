//
//  FetchUserUseCaseTests.swift
//  RetailBankingAppTests
//
//  Created by Kathika Suresh on 21/12/26.
//

import XCTest
@testable import RetailBankingApp

@MainActor
final class FetchUserUseCaseTests: XCTestCase {
    private var sut: FetchUserUseCase!
    private var repo: FakeUserRepo!

    override func setUpWithError() throws {
        try super.setUpWithError()
        repo = FakeUserRepo()
        sut = FetchUserUseCase(userRepository: repo)
    }

    override func tearDownWithError() throws {
        sut = nil
        try super.tearDownWithError()
    }


    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }
    
    func testFetchUserSuccessReturnsUser() async throws {
        repo.result = .success(User(id: 1, name: "John", username: "johnny", email: "john@gmail.com"))
        let user = try await sut.fetchUser()
        XCTAssertEqual(user.name, "John")
        XCTAssertEqual(user.email, "john@gmail.com")
        
    }
    
    func testFetchUserFailureThrowsError() async throws {
    
        repo.result = .failure(URLError(.notConnectedToInternet))
        
        do {
            _ = try await sut.fetchUser()
            XCTFail("Should throw error")
        } catch {
            XCTAssertTrue(error is URLError)
        }
        
        
    }

}
