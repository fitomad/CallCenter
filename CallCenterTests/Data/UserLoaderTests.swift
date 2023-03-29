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
            let userLoader = UserLoader()
            let users = try userLoader.loadUsers()
            
            XCTAssertEqual(users.count, 10)
        } catch let error {
            XCTFail(error.localizedDescription)
        }
        
        self.wait(for: [ expectation ], timeout: 5.0)
    }

    func testLoadUserPerformance() throws {
        self.measure {
            try? testLoadUser()
        }
    }

}
