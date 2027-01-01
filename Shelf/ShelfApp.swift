//
//  ShelfApp.swift
//  Shelf
//
//  Created by Victor Hudson on 11/5/26.
//

import SwiftUI

@main
struct ShelfApp: App {
    @State private var library = Library(server: ShelfClient())

    var body: some Scene {
        WindowGroup {
            ContentView(library: library)
        }
    }
}
