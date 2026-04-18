//
//  Album.swift
//  TransitionDemo
//
//  Created by Tobiasz Dobrowolski on 18/04/2026.
//

import SwiftUI

struct Album: Identifiable {
    let id: String
    let color: Color
}

extension [Album] {
    static let mock: [Album] = [
        Album(id: "1", color: .red),
        Album(id: "2", color: .orange),
        Album(id: "3", color: .yellow),
        Album(id: "4", color: .green),
        Album(id: "5", color: .blue),
        Album(id: "6", color: .indigo),
        Album(id: "7", color: .purple),
        Album(id: "8", color: .pink),
        Album(id: "9", color: .red),
        Album(id: "10", color: .orange),
        Album(id: "11", color: .yellow),
        Album(id: "12", color: .green),
        Album(id: "13", color: .blue),
        Album(id: "14", color: .indigo),
        Album(id: "15", color: .purple),
        Album(id: "16", color: .pink)
    ]
}
