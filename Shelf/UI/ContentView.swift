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
    @State private var isAddingBook = false

    // MARK: - View
    var body: some View {
        NavigationStack {
            List(library.books) { book in
                NavigationLink(value: book) {
                    VStack(alignment: .leading) {
                        Text(book.title)
                        Text(book.authorsDisplayString)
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
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        isAddingBook = true
                    } label: {
                        Label("Add Book", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $isAddingBook) {
                AddBookView(library: library)
            }
            .navigationDestination(for: Book.self) { book in
                BookDetailView(book: book)
            }
        }
    }
}

#Preview {
    ContentView(library: .preview)
}
