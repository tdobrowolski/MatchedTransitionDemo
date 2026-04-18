//
//  ListView.swift
//  TransitionDemo
//
//  Created by Tobiasz Dobrowolski on 18/04/2026.
//

import SwiftUI

struct ListView: View {
    private let gridLayout = [
        GridItem(.flexible(), spacing: 16.0),
        GridItem(.flexible(), spacing: 0.0)
    ]

    @Namespace private var articleTransitionAnimation
    @Namespace private var albumTransitionAnimation

    @State private var albums: [Album] = .mock

    @State private var selectedAlbum: Album?
    @State private var selectedArticle: Article?

    var body: some View {
        NavigationStack {
            scrollView
                .navigationTitle("Albums")
                .sheet(item: $selectedAlbum) {
                    DetailsView(
                        album: $0,
                        animation: albumTransitionAnimation
                    )
                }
                .fullScreenCover(item: $selectedArticle) {
                    ArticleView(
                        article: $0,
                        animation: articleTransitionAnimation
                    )
                }
        }
    }

    private var scrollView: some View {
        ScrollView {
            VStack(spacing: 16.0) {
                articlesCarousel
                grid
            }
            .padding(.horizontal, 16.0)
        }
    }

    private var articlesCarousel: some View {
        HeroCarouselView(
            articleTransitionAnimation: articleTransitionAnimation,
            didTapArticle: { selectedArticle = $0 }
        )
    }

    private var grid: some View {
        LazyVGrid(columns: gridLayout, spacing: 16.0) {
            ForEach(albums) { album in
                RoundedRectangle(cornerRadius: 24.0)
                    .fill(album.color)
                    .onTapGesture { selectedAlbum = album }
                    .aspectRatio(1.0, contentMode: .fill)
                    .matchedTransitionSource(id: album.id, in: albumTransitionAnimation) { source in
                        source
                            .clipShape(RoundedRectangle(cornerRadius: 24.0))
                            .background(album.color)
                    }
            }
        }
    }
}

#Preview {
    ListView()
}
