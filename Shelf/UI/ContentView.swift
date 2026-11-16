//
//  ContentView.swift
//  Shelf
//
//  Created by Victor Hudson on 11/5/26.
//

import SwiftUI

struct ContentView: View {

    // MARK: - Properties
    private let titles = [
        "Interview with the Vampire: Anne Rice",
        "Casino Royale: Ian Fleming",
        "The Bourne Identity: Robert Ludlum",
    ]

    // MARK: - View
    var body: some View {
        NavigationStack {
            List(titles, id: \.self) { title in
                Text(title)
            }
            .navigationTitle("Shelf")
        }
    }
}

#Preview {
    ContentView()
}
