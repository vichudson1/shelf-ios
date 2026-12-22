//
//  TestFixtures.swift
//  ShelfTests
//
//  Created by Victor Hudson on 11/11/26.
//

@testable import Shelf

extension Book {
    static func sample(
        title: String = "Dune",
        authors: [Author] = [Author(firstName: "Frank", lastName: "Herbert")]
    ) -> Book {
        Book(title: title, authors: authors, status: .unread)
    }
}
