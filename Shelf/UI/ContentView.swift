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
    @State private var loadAttempt = 0
    @State private var deleteFailed = false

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
                        Task {
                            do {
                                try await library.remove(book)
                            } catch {
                                deleteFailed = true
                            }
                        }
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
            .alert(
                "Couldn't Delete Book",
                isPresented: $deleteFailed
            ) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(
                    "The book has been returned to your list. Check your connection and try again."
                )
            }
            .overlay {
                if loadFailed && library.books.isEmpty {
                    ContentUnavailableView {
                        Label(
                            "Can't Load Your Books",
                            systemImage: "exclamationmark.triangle")
                    } description: {
                        Text("Check your connection.")
                    } actions: {
                        Button("Try Again") {
                            loadAttempt += 1
                        }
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
        .task(id: loadAttempt) {
            do {
                try await library.load()
                loadFailed = false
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
