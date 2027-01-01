//
//  URLRequest+Extensions.swift
//  Shelf
//
//  Created by Victor Hudson on 1/1/27.
//

import Foundation

extension URLRequest {
    /// Creates a request that uses the given HTTP method.
    /// - Parameters:
    ///   - url: The address to send the request to.
    ///   - method: What to ask the server to do.
    init(url: URL, method: HTTPMethod) {
        self.init(url: url)
        httpMethod = method.rawValue
    }
}
