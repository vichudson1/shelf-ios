//
//  ContentView.swift
//  Shelf
//
//  Created by Victor Hudson on 11/5/26.
//

import SwiftUI

struct ContentView: View {

    // MARK: - Properties
    let library: Library

    // MARK: - View
    var body: some View {
        NavigationStack {
            List(library.books) { book in
                NavigationLink(value: book) {
                    VStack(alignment: .leading) {
                        Text(book.title)
                        Text(book.author.displayName)
                            .foregroundStyle(.secondary)
                    }
                }
                .swipeActions {
                    Button(role: .destructive) {
                        library.remove(book)
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
            .navigationTitle("Shelf")
            .navigationDestination(for: Book.self) { book in
                BookDetailView(book: book)
            }
        }
    }
}

#Preview {
    ContentView(library: .preview)
}
