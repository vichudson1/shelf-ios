//
//  BookRecordTests.swift
//  Shelf
//
//  Created by Victor Hudson on 12/21/26.
//

import Foundation
import Testing

@testable import Shelf

@MainActor
struct BookRecordTests {
    @Test("Reads a book from JSON")
    func decodesBookRecord() throws {
        let json = """
            {
                "id": "7B12D57C-4946-40BF-9E9B-6796658BB9FC",
                "title": "Good Omens",
                "status": "unread",
                "authorIDs": [
                    "27C967A5-3A0C-486E-BE68-6E7EA9CB7822",
                    "259EFD71-5D53-4696-B1B4-67534E330377"
                ]
            }
            """
        let book = try JSONDecoder().decode(BookRecord.self, from: Data(json.utf8))

        #expect(book.title == "Good Omens")
        #expect(book.authorIDs.count == 2)
        #expect(book.status == .unread)
    }
}
