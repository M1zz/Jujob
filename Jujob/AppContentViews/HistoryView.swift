//
//  HistoryView.swift
//  Jujob
//
//  Created by hyunho lee on 2024/11/24.
//
//  모아 둔 주접의 히스토리 칸 (→ SavedQuotesView).
//

import SwiftUI

struct HistoryView: View {
    @ObservedObject var preferencesManager = UserPreferencesManager.shared
    @ObservedObject var widgetManager: WidgetManager

    var body: some View {
        if preferencesManager.quoteHistory.isEmpty {
            SavedEmptyState(icon: "clock.fill",
                            title: "히스토리가 비어있어요",
                            message: "주접을 확인하면\n자동으로 기록돼요!")
        } else {
            ScrollView {
                LazyVStack(spacing: 18) {
                    ForEach(preferencesManager.quoteHistory) { history in
                        SavedQuoteCard(quoteText: history.quoteText,
                                       widgetManager: widgetManager,
                                       preferencesManager: preferencesManager) {
                            HistoryHeader(history: history)
                        }
                    }
                }
                .padding()
            }
        }
    }
}

/// 어느 순간의 주접이었는지와 본 때.
private struct HistoryHeader: View {
    let history: QuoteHistory

    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.setLocalizedDateFormatFromTemplate("MMdd jjmm")
        return formatter.string(from: history.viewedAt)
    }

    var body: some View {
        HStack {
            Text(QuoteCategory(rawValue: history.category)?.displayName ?? history.category)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(JujobTheme.chip, in: Capsule())
            Spacer()
            Text(formattedDate)
                .font(.caption)
        }
        .foregroundStyle(JujobTheme.ink)
    }
}

struct HistoryView_Previews: PreviewProvider {
    static var previews: some View {
        HistoryView(widgetManager: WidgetManager()).jujobScreen()
    }
}
