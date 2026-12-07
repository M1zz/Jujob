//
//  JujobWidget.swift
//  JujobWidget
//
//  Created by hyunho lee on 2023/07/04.
//

import WidgetKit
import SwiftUI

struct JujobWidget: Widget {
    let kind: String = "JujobWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            JujobWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("주접 위젯")
        .description("매일 매일 나를 사랑해요")
        // 홈 화면 크기는 그대로, 잠금화면은 글이 들어가는 두 자리만. 동그란 자리는 문장이 들어가지 않아 뺀다.
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge, .systemExtraLarge,
                            .accessoryRectangular, .accessoryInline])
    }
}

/// 놓인 자리에 맞는 모양을 고른다 — 홈 화면은 꾸민 카드, 잠금화면은 글자만.
struct JujobWidgetEntryView: View {
    @Environment(\.widgetFamily) private var family
    let entry: QuoteEntry

    var body: some View {
        switch family {
        case .accessoryRectangular, .accessoryInline:
            LockScreenQuote(entry: entry, isInline: family == .accessoryInline)
                .widgetBackground { EmptyView() }
        default:
            WidgetView(entry: entry, manager: WidgetManager())
                .widgetBackground { WidgetBackground(manager: WidgetManager()) }
        }
    }
}

/// 잠금화면의 주접. 색 · 글꼴 · 배경은 시스템이 정하므로(vibrant) 꾸밈 없이 글자만 둔다.
private struct LockScreenQuote: View {
    let entry: QuoteEntry
    let isInline: Bool

    /// 주접은 두 줄로 끊어 적혀 있다. 좁은 자리에서는 줄바꿈을 풀어 자리에 맞게 흐르게 한다.
    private var text: String {
        (entry.quote?.text ?? WidgetManager().currentQuote.text).replacingOccurrences(of: "\n", with: " ")
    }

    var body: some View {
        if isInline {
            Text(verbatim: text)
        } else {
            Text(verbatim: text)
                .font(.headline)
                .lineLimit(3)
                .minimumScaleFactor(0.6)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                .widgetAccentable()
        }
    }
}

private extension View {
    /// iOS 17 부터 위젯 배경은 `containerBackground` 로 건다. 그 전에는 뷰가 스스로 그린다(`WidgetView`).
    @ViewBuilder
    func widgetBackground<Background: View>(@ViewBuilder _ background: () -> Background) -> some View {
        if #available(iOS 17.0, *) {
            containerBackground(for: .widget, content: background)
        } else {
            self
        }
    }
}

struct JujobWidget_Previews: PreviewProvider {
    static var previews: some View {
        if #available(iOS 17.0, *) {
            WidgetView(entry: QuoteEntry(date: Date(), quote: nil), manager: WidgetManager())
                .containerBackground(for: .widget) { WidgetBackground(manager: WidgetManager()) }
                .previewContext(WidgetPreviewContext(family: .systemSmall))
        } else {
            WidgetView(entry: QuoteEntry(date: Date(), quote: nil), manager: WidgetManager())
                .previewContext(WidgetPreviewContext(family: .systemSmall))
        }
    }
}
