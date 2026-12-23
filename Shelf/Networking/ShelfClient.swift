//
//  ShelfClient.swift
//  Shelf
//
//  Created by Victor Hudson on 12/23/26.
//

import Foundation

struct ShelfClient {
    private let baseURL = URL(string: "http://localhost:3000")!

    /// Fetches every author from the Shelf server.
    func fetchAuthors() async throws -> [AuthorRecord] {
        let url = baseURL.appending(path: "authors")
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
            (200...299).contains(httpResponse.statusCode)
        else {
            throw URLError(.badServerResponse)
        }
        let authors = try JSONDecoder().decode([AuthorRecord].self, from: data)

        return authors
    }

    /// Fetches every book from the Shelf server.
    func fetchBooks() async throws -> [BookRecord] {
        let url = baseURL.appending(path: "books")
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
            (200...299).contains(httpResponse.statusCode)
        else {
            throw URLError(.badServerResponse)
        }
        let books = try JSONDecoder().decode([BookRecord].self, from: data)

        return books
    }
}
