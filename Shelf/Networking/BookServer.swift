//
//  BookServer.swift
//  Shelf
//
//  Created by Victor Hudson on 1/1/27.
//

import Foundation

/// A place the library gets its books from and saves changes to.
protocol BookServer {
    /// Fetches every author from the server.
    func fetchAuthors() async throws -> [AuthorRecord]

    /// Fetches every book from the server.
    func fetchBooks() async throws -> [BookRecord]

    /// Deletes a book from the server.
    ///
    /// A book the server can't find counts as deleted.
    /// - Parameter id: The identifier of the book to delete.
    /// - Throws: An error if the book couldn't be deleted.
    func deleteBook(id: UUID) async throws
}
