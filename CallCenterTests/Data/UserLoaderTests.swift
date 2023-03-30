//
//  UserLoaderTests.swift
//  CallCenterTests
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import XCTest
@testable import CallCenter

final class UserLoaderTests: XCTestCase {
    func testLoadUser() throws {
        let expectation = self.expectation(description: "Load users from JSON")
        
        do {
            let userLoader = CallCenterLoader()
            let users = try userLoader.loadUsers()
            
            XCTAssertEqual(users.count, 10)
        } catch let error {
            XCTFail(error.localizedDescription)
        }
        
        expectation.fulfill()
        
        self.wait(for: [ expectation ], timeout: 5.0)
    }

    func testLoadUserPerformance() throws {
        self.measure {
            try? testLoadUser()
        }
    }

    func testLoadPhoneCalls() throws {
        let expectation = self.expectation(description: "Load phone calls from JSON")
        
        do {
            let userLoader = CallCenterLoader()
            let phoneCalls = try userLoader.loadPhoneCalls()
            
            XCTAssertEqual(phoneCalls.count, 100)
        } catch let error {
            XCTFail(error.localizedDescription)
        }
        
        expectation.fulfill()
        
        self.wait(for: [ expectation ], timeout: 5.0)
    }
}
