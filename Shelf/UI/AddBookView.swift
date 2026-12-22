//
//  AddBookView.swift
//  Shelf
//
//  Created by Victor Hudson on 11/16/26.
//

import SwiftUI

struct AddBookView: View {
    // MARK: - Properties
    let library: Library

    @State private var title = ""
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var status: ReadingStatus = .unread

    @Environment(\.dismiss) private var dismiss

    // MARK: - View
    var body: some View {
        NavigationStack {
            Form {
                Section("Book Details") {
                    TextField("Title", text: $title, axis: .vertical)
                }
                Section("Author Details") {
                    TextField("First Name", text: $firstName)
                        .textContentType(.givenName)
                    TextField("Last Name", text: $lastName)
                        .textContentType(.familyName)
                }
                Section {
                    Picker("Status", selection: $status) {
                        ForEach(ReadingStatus.allCases, id: \.self) { status in
                            Text(status.title)
                        }
                    }
                }
            }
            .navigationTitle("Add Book")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .cancel) {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .confirm) {
                        let author = Author(firstName: firstName, lastName: lastName)
                        let book = Book(title: title, authors: [author], status: status)
                        do {
                            try library.add(book)
                            dismiss()
                        } catch {
                            // Safety net. Sheet stays open, nothing typed is lost.
                        }
                    }
                    .disabled(!Book.isValidTitle(title) || firstName.isBlank)
                }
            }
            .toolbarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AddBookView(library: .preview)
}
