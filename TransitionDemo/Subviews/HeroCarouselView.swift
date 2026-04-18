//
//  HeroCarouselView.swift
//  TransitionDemo
//
//  Created by Tobiasz Dobrowolski on 18/04/2026.
//

import SwiftUI

struct HeroCarouselView: View {
    @State private var articles: [Article] = .mock
    @State private var currentPage = 0

    let articleTransitionAnimation: Namespace.ID
    let didTapArticle: (Article) -> ()

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: 400.0)
            .aspectRatio(1.4, contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 24.0))
    }

    private var content: some View {
        TabView {
            ForEach(articles) { article in
                let isFirst = article.id == articles.first?.id
                let isLast = article.id == articles.last?.id

                let leadingRadius = isFirst ? 24.0 : 0.0
                let trailingRadius = isLast ? 24.0 : 0.0

                Rectangle()
                    .fill(article.color)
                    .clipShape(
                        .rect(
                            topLeadingRadius: leadingRadius,
                            bottomLeadingRadius: leadingRadius,
                            bottomTrailingRadius: trailingRadius,
                            topTrailingRadius: trailingRadius
                        )
                    )
                    .onTapGesture { didTapArticle(article) }
                    .matchedTransitionSource(id: article.id, in: articleTransitionAnimation)
            }
        }
        .tabViewStyle(.page)
    }
}

#Preview {
    HeroCarouselView(
        articleTransitionAnimation: Namespace().wrappedValue,
        didTapArticle: { _ in }
    )
    .padding()
}
