//
//  BookTests.swift
//  Shelf
//
//  Created by Victor Hudson on 12/29/26.
//

import Foundation
import Testing

@testable import Shelf

@MainActor
struct BookTests {

    @Test("🪪 A book made from a record keeps the server's values")
    func initFromRecordKeepsValues() {
        let allAuthors = [
            Author(firstName: "Neil", lastName: "Gaiman"),
            Author(firstName: "Terry", lastName: "Pratchett"),
        ]
        let authorIDs = allAuthors.map { $0.id }
        let record = BookRecord(
            id: UUID(),
            title: "Good Omens",
            status: .unread,
            authorIDs: authorIDs)

        let book = Book(record: record, allAuthors: allAuthors)

        #expect(book.title == record.title)
        #expect(book.id == record.id)
        #expect(book.status == record.status)
        #expect(book.authors == allAuthors)
    }

    @Test("📚 Authors come out in cover order")
    func initFromRecordKeepsAuthorOrder() {
        let neil = Author(firstName: "Neil", lastName: "Gaiman")
        let terry = Author(firstName: "Terry", lastName: "Pratchett")
        let allAuthors = [terry, neil]
        let authorIDs = [neil.id, terry.id]
        let record = BookRecord.sample(authorIDs: authorIDs)

        let book = Book(record: record, allAuthors: allAuthors)

        #expect(book.authors == [neil, terry])
    }

    @Test("👻 A missing author gets skipped")
    func initFromRecordSkipsMissingAuthor() {
        let anne = Author(firstName: "Anne", lastName: "Rice")
        let record = BookRecord.sample(authorIDs: [UUID(), anne.id])
        let book = Book(record: record, allAuthors: [anne])

        #expect(book.authors == [anne])
    }
}
