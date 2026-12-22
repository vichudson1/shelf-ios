//
//  AuthorRecord.swift
//  Shelf
//
//  Created by Victor Hudson on 12/21/26.
//

import Foundation

/// An author, shaped the way the server stores it.
struct AuthorRecord: Codable {
    let id: UUID
    let firstName: String
    let lastName: String?
}
