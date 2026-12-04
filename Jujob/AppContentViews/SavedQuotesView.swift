//
//  SavedQuotesView.swift
//  Jujob
//
//  모아 둔 주접: 즐겨찾기와 히스토리를 한 화면에서 두 칸으로 바꿔 본다.
//

import SwiftUI

struct SavedQuotesView: View {
    enum Tab: Hashable { case favorites, history }

    @ObservedObject private var preferences = UserPreferencesManager.shared
    @ObservedObject var widgetManager: WidgetManager
    @State var tab: Tab

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("모아 둔 주접", selection: $tab) {
                    Text("즐겨찾기").tag(Tab.favorites)
                    Text("히스토리").tag(Tab.history)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.vertical, 8)

                switch tab {
                case .favorites: FavoritesView(widgetManager: widgetManager)
                case .history: HistoryView(widgetManager: widgetManager)
                }
            }
            .jujobScreen()
            .navigationTitle("모아 둔 주접")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // 즐겨찾기한 주접을 글로 내보내기 · 공유 (무료)
                if tab == .favorites, !preferences.favoriteQuotes.isEmpty {
                    ToolbarItem(placement: .navigationBarLeading) {
                        ShareLink(item: favoritesText) {
                            Image(systemName: "square.and.arrow.up")
                                .foregroundStyle(JujobTheme.ink)
                        }
                        .accessibilityLabel(Text("즐겨찾기 공유"))
                    }
                }
                CloseToolbarButton()
            }
        }
    }

    /// 즐겨찾기한 주접을 한 줄 띄워 이은 글. 이름을 넣었으면 '당신' 대신 그 이름으로.
    private var favoritesText: String {
        preferences.favoriteQuotes.sorted()
            .map { preferences.customizeQuote($0) }
            .joined(separator: "\n\n")
    }
}

/// 모아 둔 주접의 한 장: 주접은 작은 노란 말풍선에, 그 아래에 이 주접으로 할 수 있는 일.
struct SavedQuoteCard<Header: View>: View {
    let quoteText: String
    @ObservedObject var widgetManager: WidgetManager
    @ObservedObject var preferencesManager: UserPreferencesManager
    @ViewBuilder var header: Header

    private var isFavorite: Bool { preferencesManager.isFavorite(quoteText: quoteText) }
    private var isCurrent: Bool { widgetManager.currentQuote.text == quoteText }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            header
            Text(preferencesManager.customizeQuote(quoteText))
                .font(.system(.title3, design: .rounded, weight: .bold))
                .foregroundStyle(JujobTheme.plum)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
                .background(JujobTheme.bubble, in: RoundedRectangle(cornerRadius: 20, style: .continuous))

            HStack(spacing: 4) {
                // 이 한마디만 내보내기. 공유 시트에서 클립키보드를 고르면 새 문구로 담긴다.
                ShareLink(item: preferencesManager.customizeQuote(quoteText)) {
                    Image(systemName: "square.and.arrow.up")
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel(Text("이 주접 공유"))

                Spacer()

                Button {
                    // 이 주접으로 설정
                    if let quote = QuotesManager.quotes.first(where: { $0.text == quoteText }) {
                        widgetManager.currentQuote = quote
                    }
                } label: {
                    Label("이 주접 사용", systemImage: isCurrent ? "checkmark.circle.fill" : "checkmark.circle")
                        .font(.subheadline.weight(.semibold))
                        .frame(minHeight: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityAddTraits(isCurrent ? .isSelected : [])

                Button {
                    preferencesManager.toggleFavorite(quoteText: quoteText)
                } label: {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel(Text("즐겨찾기"))
                .accessibilityAddTraits(isFavorite ? .isSelected : [])
            }
            .buttonStyle(.plain)
            .foregroundStyle(JujobTheme.ink)
        }
    }
}

/// 비어 있는 칸의 안내.
struct SavedEmptyState: View {
    let icon: String
    let title: LocalizedStringKey
    let message: LocalizedStringKey

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 52))
                .accessibilityHidden(true)
            Text(title)
                .font(.title2.weight(.bold))
            Text(message)
                .font(.body)
                .multilineTextAlignment(.center)
        }
        .foregroundStyle(JujobTheme.ink)
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
