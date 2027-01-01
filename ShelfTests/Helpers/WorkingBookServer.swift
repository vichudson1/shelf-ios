//
//  WorkingBookServer.swift
//  Shelf
//
//  Created by Victor Hudson on 1/1/27.
//

import Foundation

@testable import Shelf

struct WorkingBookServer: BookServer {
    func fetchAuthors() -> [AuthorRecord] {
        []
    }

    func fetchBooks() -> [BookRecord] {
        []
    }

    func deleteBook(id: UUID) {

    }
}
