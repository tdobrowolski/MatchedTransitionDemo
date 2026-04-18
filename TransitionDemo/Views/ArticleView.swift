//
//  ArticleView.swift
//  TransitionDemo
//
//  Created by Tobiasz Dobrowolski on 18/04/2026.
//

import SwiftUI

struct ArticleView: View {
    let article: Article
    let animation: Namespace.ID

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        content
            .ignoresSafeArea()
    }

    private var content: some View {
        VStack(spacing: 16.0) {
            Rectangle()
                .fill(article.color)
                .frame(maxWidth: .infinity)
                .frame(height: 400.0)
                .overlay(alignment: .bottomTrailing) {
                    button
                        .padding()
                }
                .navigationTransition(.zoom(sourceID: article.id, in: animation))

            description
                .padding(.horizontal, 16.0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    private var button: some View {
        Button {
            dismiss()
        } label: {
            Label {
                Text("Save for later")
            } icon: {
                Image(systemName: "bookmark")
            }
            .font(.headline)
            .bold()
            .padding(8.0)
        }
        .buttonStyle(.glassProminent)
        .tint(article.color.opacity(0.8))
    }

    private var description: some View {
        Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec venenatis vulputate lorem. Maecenas vestibulum mollis diam. Sed lectus. Donec sodales sagittis magna.")
            .fontDesign(.serif)
    }
}

#Preview {
    ArticleView(
        article: .init(id: "1", color: .orange),
        animation: Namespace().wrappedValue
    )
}
