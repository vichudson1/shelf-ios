//
//  LibraryTests.swift
//  ShelfTests
//
//  Created by Victor Hudson on 11/5/26.
//

import Foundation
import Testing

@testable import Shelf

@MainActor
struct LibraryTests {
    @Test("Clean titles are saved as-is")
    func addKeepsCleanTitle() throws {
        let library = Library.sample()

        try library.add(Book.sample())

        #expect(library.books.count == 1)
        #expect(library.books.first?.title == "Dune")
    }

    @Test("Titles are trimmed")
    func addTrimsTitle() throws {
        let library = Library.sample()

        try library.add(Book.sample(title: " Dune\n"))

        #expect(library.books.count == 1)
        #expect(library.books.first?.title == "Dune")
    }

    @Test("Blank titles are rejected", arguments: ["", "   ", "\n"])
    func addRejectsBlankTitle(title: String) {
        let library = Library.sample()

        #expect(throws: LibraryError.blankTitle) {
            try library.add(Book.sample(title: title))
        }

        #expect(library.books.isEmpty)
    }

    @Test("Different authors stay separate")
    func addKeepsDifferentAuthorsSeparate() throws {
        let library = Library.sample()

        try library.add(
            Book.sample(
                title: "Project Hail Mary",
                authors: [
                    Author(
                        firstName: "Andy",
                        lastName: "Weir")
                ])
        )

        try library.add(
            Book.sample(
                title: "The Martian",
                authors: [
                    Author(firstName: "Andy")
                ]
            )
        )

        #expect(library.authors.count == 2)
    }

    @Test(
        "Matching authors are reused, ignoring case and extra spaces",
        arguments: [
            ("Andy", "Weir"),
            ("andy", "weir"),
            ("ANDY", "WEIR"),
            ("aNdY", "wEiR"),
            ("  Andy ", "Weir\n"),
        ]
    )
    func addReusesMatchingAuthor(firstName: String, lastName: String) throws {
        let library = Library.sample()

        let book1 = Book.sample(
            title: "Project Hail Mary",
            authors: [
                Author(
                    firstName: "Andy",
                    lastName: "Weir")
            ]
        )

        let book2 = Book.sample(
            title: "The Martian",
            authors: [
                Author(
                    firstName: firstName,
                    lastName: lastName)
            ]
        )

        try library.add(book1)
        try library.add(book2)

        #expect(library.authors.count == 1)
        #expect(book2.authors == book1.authors)
    }

    @Test("Removing a book keeps the others")
    func removeKeepsOtherBooks() async throws {
        let library = Library.sample()

        let book1 = Book.sample(title: "Dune")
        let book2 = Book.sample(title: "Emma")
        let book3 = Book.sample(title: "Holes")

        try library.add(book1)
        try library.add(book2)
        try library.add(book3)

        try await library.remove(book2)

        #expect(library.books == [book1, book3])
    }

    @Test("Co-authors stay in order")
    func addKeepsAuthorOrder() throws {
        let library = Library.sample()

        let book1 = Book.sample(
            title: "Mort",
            authors: [
                Author(
                    firstName: "Terry",
                    lastName: "Pratchett")
            ]
        )

        let book2 = Book.sample(
            title: "Good Omens",
            authors: [
                Author(
                    firstName: "Neil",
                    lastName: "Gaiman"),
                Author(
                    firstName: "Terry",
                    lastName: "Pratchett"),
            ]
        )

        try library.add(book1)
        try library.add(book2)

        #expect(library.authors.count == 2)
        #expect(book1.authors.first == book2.authors.last)

        let authors = book2.authors.map(\.displayName)
        #expect(authors == ["Neil Gaiman", "Terry Pratchett"])
    }

    @Test("Books with no authors are saved")
    func addAllowsNoAuthors() throws {
        let library = Library.sample()

        let book1 = Book.sample(
            title: "Beowulf",
            authors: []
        )

        try library.add(book1)

        #expect(library.books.count == 1)
        #expect(library.authors.isEmpty)
        #expect(library.books.first?.authorsDisplayString == "Unknown Author")
    }

    @Test("Replaced books share the library's authors")
    func replaceContentsSharesAuthors() throws {
        let library = Library.sample()

        let authorRecord = AuthorRecord(
            id: UUID(),
            firstName: "Anne",
            lastName: "Rice")

        let book1 = BookRecord.sample(authorIDs: [authorRecord.id])
        let book2 = BookRecord.sample(authorIDs: [authorRecord.id])

        library.replaceContents(authorRecords: [authorRecord], bookRecords: [book1, book2])

        let author = try #require(library.authors.first)

        #expect(library.books.count == 2)
        #expect(library.authors.count == 1)
        for book in library.books {
            #expect(author === book.authors.first)
        }
    }

    @Test("Replacing drops the old books and authors")
    func replaceContentsDropsOldContents() {
        let library = Library.sample()

        let authorRecord1 = AuthorRecord(
            id: UUID(),
            firstName: "Anne",
            lastName: "Rice")
        let authorRecord2 = AuthorRecord(
            id: UUID(),
            firstName: "Ian",
            lastName: "Fleming")

        let book1 = BookRecord.sample(authorIDs: [authorRecord1.id])
        let book2 = BookRecord.sample(authorIDs: [authorRecord2.id])

        library.replaceContents(authorRecords: [authorRecord1], bookRecords: [book1])
        library.replaceContents(authorRecords: [authorRecord2], bookRecords: [book2])

        #expect(library.authors.map(\.id) == [authorRecord2.id])
        #expect(library.books.map(\.id) == [book2.id])
    }

    @Test("Authors with the same name stay separate")
    func replaceContentsKeepsSameNamedAuthorsSeparate() {
        let library = Library.sample()

        let authorRecord1 = AuthorRecord(
            id: UUID(),
            firstName: "John",
            lastName: "Smith")
        let authorRecord2 = AuthorRecord(
            id: UUID(),
            firstName: "John",
            lastName: "Smith")

        library.replaceContents(authorRecords: [authorRecord1, authorRecord2], bookRecords: [])

        #expect(library.authors.count == 2)
    }

    @Test("A failed delete puts the book back in its place")
    func removeRestoresBookOnFailure() async throws {
        let library = Library.sample(server: FailingBookServer())
        let book1 = Book.sample(
            title: "Dune"
        )
        let book2 = Book.sample(
            title: "Emma"
        )
        let book3 = Book.sample(
            title: "Holes"
        )
        try library.add(book1)
        try library.add(book2)
        try library.add(book3)

        await #expect(throws: URLError.self) {
            try await library.remove(book2)
        }

        #expect(library.books.map(\.title) == ["Dune", "Emma", "Holes"])
    }
}
