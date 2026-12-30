//
//  Book.swift
//  Shelf
//
//  Created by Victor Hudson on 11/9/26.
//

import Foundation
import Observation

/// A book in the reader's library.
@Observable final class Book: Identifiable {
    /// The book's title.
    var title: String

    /// The people who wrote the book, or empty if the author is unknown.
    var authors: [Author]

    /// Where the reader is with this book.
    var status: ReadingStatus

    /// A presentable string of author names or "Unknown Author" for empty authors.
    var authorsDisplayString: String {
        guard !authors.isEmpty else { return "Unknown Author" }
        return authors.map(\.displayName).formatted()
    }

    /// A stable identifier used for identity, equality, and hashing.
    let id: UUID

    /// Creates a book.
    /// - Parameters:
    ///   - title: The book's title.
    ///   - authors: The people who wrote the book.
    ///   - status: Where the reader is with this book.
    ///   - id: The book's identifier, defaults to a new one.
    init(title: String, authors: [Author], status: ReadingStatus, id: UUID = UUID()) {
        self.title = title
        self.authors = authors
        self.status = status
        self.id = id
    }
}

// MARK: - Hashable Conformance
extension Book: Hashable {
    nonisolated static func == (lhs: Book, rhs: Book) -> Bool {
        lhs.id == rhs.id
    }

    nonisolated func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

// MARK: - Static Methods
extension Book {
    /// Returns a Boolean value indicating whether a title is usable.
    /// - Parameter title: The title to check.
    /// - Returns: `true` if the title has at least one non-whitespace character.
    static func isValidTitle(_ title: String) -> Bool {
        !title.isBlank
    }
}

// MARK: - Creating from a Record
extension Book {
    /// Creates a book from a server record, keeping the server's identifier.
    ///
    /// Authors keep the record's order. An ID with no matching author is skipped.
    /// - Parameters:
    ///   - record: The record to convert.
    ///   - allAuthors: The authors to search for the book's own.
    convenience init(record: BookRecord, allAuthors: [Author]) {
        let bookAuthors = record.authorIDs.compactMap { id in
            allAuthors.first { author in
                author.id == id
            }
        }

        self.init(
            title: record.title,
            authors: bookAuthors,
            status: record.status,
            id: record.id)
    }
}
