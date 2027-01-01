//
//  ShelfClient.swift
//  Shelf
//
//  Created by Victor Hudson on 12/23/26.
//

import Foundation

struct ShelfClient: BookServer {
    private let baseURL = URL(string: "http://localhost:3000")!

    /// Fetches every author from the Shelf server.
    func fetchAuthors() async throws -> [AuthorRecord] {
        try await fetch(from: "authors")
    }

    /// Fetches every book from the Shelf server.
    func fetchBooks() async throws -> [BookRecord] {
        try await fetch(from: "books")
    }

    /// Deletes a book from the Shelf server.
    ///
    /// A book the server can't find counts as deleted.
    /// - Parameter id: The identifier of the book to delete.
    /// - Throws: `URLError` if the request fails or the server returns any other error status.
    func deleteBook(id: UUID) async throws {
        let url = baseURL.appending(components: "books", id.uuidString)
        let request = URLRequest(url: url, method: .delete)

        let (_, response) = try await URLSession.shared.data(for: request)
        // A 404 means the book is already gone, which is what we wanted.
        guard let httpResponse = response as? HTTPURLResponse,
            (200...299).contains(httpResponse.statusCode)
                || httpResponse.statusCode == 404
        else {
            throw URLError(.badServerResponse)
        }
    }

    /// Fetches JSON from the Shelf server and decodes it.
    /// - Parameter path: The path to fetch, such as "books".
    /// - Returns: The decoded response, in whatever type the caller asks for.
    /// - Throws: `URLError` if the request fails or the server returns an error status,
    ///   or `DecodingError` if the JSON doesn't match `Response`.
    private func fetch<Response: Decodable>(from path: String) async throws -> Response {
        let url = baseURL.appending(path: path)
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
            (200...299).contains(httpResponse.statusCode)
        else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(Response.self, from: data)
    }
}
