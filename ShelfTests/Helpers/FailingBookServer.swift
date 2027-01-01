//
//  FailingBookServer.swift
//  Shelf
//
//  Created by Victor Hudson on 1/1/27.
//

import Foundation

@testable import Shelf

struct FailingBookServer: BookServer {
    func fetchAuthors() async throws -> [AuthorRecord] {
        throw URLError(.badServerResponse)
    }

    func fetchBooks() async throws -> [BookRecord] {
        throw URLError(.badServerResponse)
    }

    func deleteBook(id: UUID) async throws {
        throw URLError(.badServerResponse)
    }
}
