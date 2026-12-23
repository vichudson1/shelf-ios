//
//  AuthorRecordTests.swift
//  Shelf
//
//  Created by Victor Hudson on 12/22/26.
//

import Foundation
import Testing

@testable import Shelf

@MainActor
struct AuthorRecordTests {
    @Test("Reads an author from JSON")
    func decodesAuthorRecord() throws {
        let json = """
            {
                "id": "6545A5E1-C608-4E37-AF9C-F07A166034F7",
                "firstName": "Anne",
                "lastName": "Rice"
            }
            """
        let author = try JSONDecoder().decode(AuthorRecord.self, from: Data(json.utf8))

        #expect(author.firstName == "Anne")
        #expect(author.lastName == "Rice")
        #expect(author.id == UUID(uuidString: "6545A5E1-C608-4E37-AF9C-F07A166034F7"))
    }

    @Test("Reads an author with no last name")
    func decodesAuthorRecordWithoutLastName() throws {
        let json = """
            {
                "id": "9D1F4B7A-2C36-4E85-A1D9-5B70E3C8F214",
                "firstName": "Homer"
            }
            """
        let author = try JSONDecoder().decode(AuthorRecord.self, from: Data(json.utf8))

        #expect(author.firstName == "Homer")
        #expect(author.lastName == nil)
        #expect(author.id == UUID(uuidString: "9D1F4B7A-2C36-4E85-A1D9-5B70E3C8F214"))
    }
}
