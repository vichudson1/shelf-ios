//
//  Library+Preview.swift
//  Shelf
//
//  Created by Victor Hudson on 11/15/26.
//

#if DEBUG
    // MARK: - Preview library for SwiftUI Canvas
    extension Library {

        /// Returns a sample library for view previews.
        static var preview: Library {
            let library = Library(server: ShelfClient())

            let book1 = Book(
                title: "Interview with the Vampire",
                authors: [Author(firstName: "Anne", lastName: "Rice")],
                status: .read)
            try! library.add(book1)

            let book2 = Book(
                title: "Casino Royale",
                authors: [Author(firstName: "Ian", lastName: "Fleming")],
                status: .unread)
            try! library.add(book2)

            let book3 = Book(
                title: "The Bourne Identity",
                authors: [Author(firstName: "Robert", lastName: "Ludlum")],
                status: .reading)
            try! library.add(book3)

            let book4 = Book(
                title: "Good Omens",
                authors: [
                    Author(firstName: "Neil", lastName: "Gaiman"),
                    Author(firstName: "Terry", lastName: "Pratchett"),
                ],
                status: .unread)
            try! library.add(book4)

            let book5 = Book(
                title: "Beowulf",
                authors: [],
                status: .unread)
            try! library.add(book5)

            return library
        }
    }
#endif
