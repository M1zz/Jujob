//
//  FavoritesView.swift
//  Jujob
//
//  Created by hyunho lee on 2024/11/24.
//
//  모아 둔 주접의 즐겨찾기 칸 (→ SavedQuotesView).
//

import SwiftUI

struct FavoritesView: View {
    @ObservedObject var preferencesManager = UserPreferencesManager.shared
    @ObservedObject var widgetManager: WidgetManager

    var body: some View {
        if preferencesManager.favoriteQuotes.isEmpty {
            SavedEmptyState(icon: "heart.fill",
                            title: "즐겨찾기가 비어있어요",
                            message: "마음에 드는 주접에\n하트를 눌러 모아 보세요!")
        } else {
            ScrollView {
                LazyVStack(spacing: 18) {
                    ForEach(preferencesManager.favoriteQuotes.sorted(), id: \.self) { quoteText in
                        SavedQuoteCard(quoteText: quoteText,
                                       widgetManager: widgetManager,
                                       preferencesManager: preferencesManager) { EmptyView() }
                    }
                }
                .padding()
            }
        }
    }
}

struct FavoritesView_Previews: PreviewProvider {
    static var previews: some View {
        FavoritesView(widgetManager: WidgetManager()).jujobScreen()
    }
}
