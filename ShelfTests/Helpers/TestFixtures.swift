//
//  TestFixtures.swift
//  ShelfTests
//
//  Created by Victor Hudson on 11/11/26.
//

import Foundation

@testable import Shelf

extension Book {
    static func sample(
        title: String = "Dune",
        authors: [Author] = [Author(firstName: "Frank", lastName: "Herbert")]
    ) -> Book {
        Book(title: title, authors: authors, status: .unread)
    }
}

extension BookRecord {
    static func sample(authorIDs: [UUID]) -> BookRecord {
        BookRecord(
            id: UUID(),
            title: "Good Omens",
            status: .unread,
            authorIDs: authorIDs)
    }
}

extension Library {
    static func sample(server: any BookServer = WorkingBookServer()) -> Library {
        Library(server: server)
    }
}
