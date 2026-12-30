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
    @State private var loadFailed = false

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
            .overlay {
                if loadFailed && library.books.isEmpty {
                    ContentUnavailableView(
                        "Can't Load Your Books",
                        systemImage: "exclamationmark.triangle",
                        description: Text("Check your connection, then try again."))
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
        .task {
            do {
                try await library.load(from: ShelfClient())
            } catch {
                print(error)
                loadFailed = true
            }
        }
    }
}

#Preview {
    ContentView(library: .preview)
}
