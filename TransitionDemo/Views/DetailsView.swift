//
//  DetailsView.swift
//  TransitionDemo
//
//  Created by Tobiasz Dobrowolski on 18/04/2026.
//

import SwiftUI

struct DetailsView: View {
    let album: Album
    let animation: Namespace.ID

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        content
    }

    private var content: some View {
        VStack(spacing: 32.0) {
            RoundedRectangle(cornerRadius: 24.0)
                .fill(album.color)
                .frame(maxWidth: 240.0, maxHeight: 240.0)
                .aspectRatio(1.0, contentMode: .fit)
                .navigationTransition(.zoom(sourceID: album.id, in: animation))

            Text("20.04.2026")
                .fontWidth(.expanded)
                .font(.largeTitle)
                .bold()

            Button {
                dismiss()
            } label: {
                Label {
                    Text("Notify me when available")
                } icon: {
                    Image(systemName: "bell")
                }
                .font(.headline)
                .bold()
                .padding(8.0)
            }
            .buttonStyle(.glassProminent)
            .tint(album.color)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding(48.0)
    }
}

#Preview {
    DetailsView(
        album: .init(id: "1", color: .orange),
        animation: Namespace().wrappedValue
    )
}
