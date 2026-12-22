//
//  BookDetailView.swift
//  Shelf
//
//  Created by Victor Hudson on 11/16/26.
//

import SwiftUI

struct BookDetailView: View {
    // MARK: - Properties
    @Bindable var book: Book

    // MARK: - View
    var body: some View {
        Form {
            Section("Title") {
                TextField("Title", text: $book.title, axis: .vertical)
            }
            Section {
                LabeledContent("Written by", value: book.authorsDisplayString)
                Picker("Status", selection: $book.status) {
                    ForEach(ReadingStatus.allCases, id: \.self) { status in
                        Text(status.title)
                    }
                }
            }
        }
        .navigationTitle(book.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Previews -
#Preview {
    NavigationStack {
        BookDetailView(book: Library.preview.books[0])
    }
}
