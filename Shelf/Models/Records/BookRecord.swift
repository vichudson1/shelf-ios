//
//  BookRecord.swift
//  Shelf
//
//  Created by Victor Hudson on 12/21/26.
//

import Foundation

/// A book, shaped the way the server stores it.
struct BookRecord: Codable {
    let id: UUID
    let title: String
    let status: ReadingStatus
    let authorIDs: [UUID]
}
