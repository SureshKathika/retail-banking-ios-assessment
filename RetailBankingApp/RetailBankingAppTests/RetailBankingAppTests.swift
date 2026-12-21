//
//  RetailBankingAppTests.swift
//  RetailBankingAppTests
//
//  Created by Kathika Suresh on 19/12/26.
//

import XCTest
@testable import RetailBankingApp

final class RetailBankingAppTests: XCTestCase {

    private var sut: LoginUseCase!
    
    override func setUpWithError() throws {
        try super.setUpWithError()
        sut = LoginUseCase()
    }

    override func tearDownWithError() throws {
        sut = nil
        try super.tearDownWithError()
    }

    func testEmptyFieldsThrowsEmptyFieldsError() {
        XCTAssertThrowsError(try sut.login(username: "", password: "")) { error in
            XCTAssertEqual(error as? LoginError, .emptyFields)
        }
    }
    
    func testWhiteSpaceUserNameThrowsEmptyFields() {
        XCTAssertThrowsError(try sut.login(username: " ", password: "Password123")) { error in
            XCTAssertEqual(error as? LoginError, .emptyFields)
        }
    }
    
    func testWrongPasswordThrowsInvalidCredentials() {
        XCTAssertNoThrow(try sut.login(username: "testuser", password: "Password123"))
    }
    
    func testUserNmaTrimmed() throws {
        XCTAssertNoThrow(try sut.login(username: " testuser", password: "Password123"))
    }

}
