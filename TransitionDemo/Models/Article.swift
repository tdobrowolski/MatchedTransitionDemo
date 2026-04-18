//
//  Article.swift
//  TransitionDemo
//
//  Created by Tobiasz Dobrowolski on 18/04/2026.
//

import SwiftUI

struct Article: Identifiable {
    let id: String
    let color: Color
}

extension [Article] {
    static let mock: [Article] = [
        Article(id: "1", color: .red),
        Article(id: "2", color: .orange),
        Article(id: "3", color: .yellow),
        Article(id: "4", color: .green),
        Article(id: "5", color: .blue)
    ]
}
