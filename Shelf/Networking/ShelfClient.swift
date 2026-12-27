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
        try await fetch(from: "authors")
    }

    /// Fetches every book from the Shelf server.
    func fetchBooks() async throws -> [BookRecord] {
        try await fetch(from: "books")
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
