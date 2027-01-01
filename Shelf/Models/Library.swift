//
//  Library.swift
//  Shelf
//
//  Created by Victor Hudson on 11/9/26.
//

import Foundation
import Observation

/// The app's in-memory store of books and their authors.
@Observable final class Library {
    /// Every book in the library, in the order it was added.
    private(set) var books: [Book] = []

    /// Every unique author in the library, added automatically by ``add(_:)``.
    private(set) var authors: [Author] = []

    /// Where the library gets its books and saves its changes.
    private let server: any BookServer

    /// Creates an empty library that talks to the given server.
    /// - Parameter server: Where the library gets its books and saves its changes.
    init(server: any BookServer) {
        self.server = server
    }
}

// MARK: - Book Management
extension Library {
    /// Adds a book to the library.
    ///
    /// The title is trimmed, and a blank title throws an error.
    /// Each author who already exists in the library, matched by name,
    /// is reused instead of being added as a duplicate.
    /// - Parameter book: The book to add.
    /// - Throws: ``LibraryError/blankTitle`` if the title is blank.
    func add(_ book: Book) throws(LibraryError) {
        let trimmed = book.title.trimmed
        guard Book.isValidTitle(trimmed) else { throw .blankTitle }
        book.authors = book.authors.map { fetchOrAdd($0) }
        book.title = trimmed
        books.append(book)
    }

    /// Removes a book from the library and deletes it from the server.
    ///
    /// The book leaves ``books`` right away, before the server answers.
    /// If the server can't delete it, the book goes back where it was.
    /// The book's authors stay in ``authors``.
    /// - Parameter book: The book to remove. Does nothing if it isn't in the library.
    /// - Throws: An error if the server couldn't delete the book.
    func remove(_ book: Book) async throws {
        guard let index = books.firstIndex(where: { $0.id == book.id }) else {
            return
        }
        books.remove(at: index)
        do {
            try await server.deleteBook(id: book.id)
        } catch {
            // Other books may have been removed while we waited, so the old spot may be gone.
            let insertIndex = min(index, books.count)
            books.insert(book, at: insertIndex)
            throw error
        }
    }
}

// MARK: - Author Management
extension Library {
    /// Returns the library's matching author, or adds the given one if there's no match.
    ///
    /// Names are compared by ``Author/displayName``, ignoring case.
    /// - Parameter author: The author to look up.
    /// - Returns: The existing author, or `author` if it was just added.
    private func fetchOrAdd(_ author: Author) -> Author {
        guard
            let existingAuthor = authors.first(where: {
                $0.displayName.localizedCaseInsensitiveCompare(
                    author.displayName
                ) == .orderedSame
            })
        else {
            authors.append(author)
            return author
        }
        return existingAuthor
    }
}

// MARK: - Server Importing
extension Library {
    /// Replaces the library's contents with records from the server.
    ///
    /// Authors are matched to books by identifier, not by name.
    /// - Parameters:
    ///   - authorRecords: Every author on the server.
    ///   - bookRecords: Every book on the server.
    func replaceContents(authorRecords: [AuthorRecord], bookRecords: [BookRecord]) {
        authors = authorRecords.map { Author(record: $0) }
        books = bookRecords.map { Book(record: $0, allAuthors: authors) }
    }

    /// Loads every author and book from the server, replacing the library's contents.
    ///
    /// If either fetch fails, the library is left as it was.
    /// - Throws: An error if either fetch fails.
    func load() async throws {
        let authorRecords = try await server.fetchAuthors()
        let bookRecords = try await server.fetchBooks()

        replaceContents(authorRecords: authorRecords, bookRecords: bookRecords)
    }
}
