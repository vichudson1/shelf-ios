//
//  AuthorTests.swift
//  Shelf
//
//  Created by Victor Hudson on 12/27/26.
//

import Foundation
import Testing

@testable import Shelf

@MainActor
struct AuthorTests {
    @Test("🪪 An author made from a record keeps the server's ID")
    func initFromRecordKeepsID() {
        let record = AuthorRecord(
            id: UUID(),
            firstName: "Anne",
            lastName: "Rice")

        let author = Author(record: record)

        #expect(record.id == author.id)
        #expect(record.firstName == author.firstName)
        #expect(record.lastName == author.lastName)
    }
}
