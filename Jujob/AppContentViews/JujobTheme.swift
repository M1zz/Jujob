//
//  JujobTheme.swift
//  Jujob
//
//  노란 말풍선과 분홍 노을.
//
//  이 앱의 주인공은 단추가 아니라 주접 한마디다. 그래서 **노랑은 주접이 담긴 말풍선과 받은 스티커, 고른 칩에만** 쓴다.
//  바탕은 아이콘의 분홍 노을(다크는 자두 밤), 글자와 주요 단추는 아이콘 입 안의 짙은 자두색.
//  색은 전부 에셋 colorset(기본 / 고대비 / 다크 / 다크 고대비)에 있다. 여기서 값을 직접 적지 않는다.
//

import SwiftUI

enum JujobTheme {
    /// 주접 말풍선 · 받은 스티커 · 고른 칩.
    static let bubble = Color("BubbleYellow")
    /// 노랑 위 글자. 밝은 모드 · 어두운 모드 모두 자두색.
    static let plum = Color("Plum")
    /// 바탕 위 글자 (밝은 모드는 자두, 어두운 모드는 밝은 분홍빛 흰색). 분홍 바탕에 흰 글자는 쓰지 않는다.
    static let ink = Color("Ink")
    static let inkSub = Color("InkSub")
    /// 주요 단추 (밝은 모드 자두 + 흰 글자, 어두운 모드 노랑 + 자두 글자).
    static let primary = Color("Primary")
    static let onPrimary = Color("OnPrimary")
    /// 작은 단추 · 고르지 않은 칩 · 아직 못 받은 스티커의 반투명 바탕.
    static let chip = Color("Chip")
    /// 설정 묶음 · 특별 주접 카드.
    static let card = Color("Card")
    static let cardSub = Color("CardSub")

    static var background: LinearGradient {
        LinearGradient(colors: [Color("SunsetTop"), Color("SunsetBottom")], startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}

extension View {
    /// 화면 바탕: 분홍 노을(다크는 자두 밤). 글자는 바탕 위 글자색으로.
    func jujobScreen() -> some View {
        foregroundStyle(JujobTheme.ink)
            .background(JujobTheme.background.ignoresSafeArea())
    }

    /// 설정 묶음 카드.
    func jujobCard(cornerRadius: CGFloat = 18) -> some View {
        background(JujobTheme.card, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    }
}

/// 시트 오른쪽 위의 닫기 단추.
struct CloseToolbarButton: ToolbarContent {
    @Environment(\.dismiss) private var dismiss

    var body: some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            Button { dismiss() } label: {
                Image(systemName: "xmark")
                    .fontWeight(.semibold)
                    .foregroundStyle(JujobTheme.ink)
            }
            .accessibilityLabel(Text("닫기"))
        }
    }
}

// MARK: - 단추

/// 화면에 하나뿐인 주요 단추.
struct JujobPrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.title3.weight(.bold))
            .multilineTextAlignment(.center)
            .foregroundStyle(JujobTheme.onPrimary)
            .frame(maxWidth: .infinity, minHeight: 28)
            .padding(.vertical, 14)
            .padding(.horizontal, 16)
            .background(JujobTheme.primary, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}

/// 작은 단추: 반투명 바탕 + 본문 글자색.
struct JujobSmallButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .multilineTextAlignment(.center)
            .foregroundStyle(JujobTheme.ink)
            .frame(maxWidth: .infinity, minHeight: 24)
            .padding(.vertical, 10)
            .padding(.horizontal, 10)
            .background(JujobTheme.chip, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}

// MARK: - 말풍선

/// 꼬리가 왼쪽 아래로 난 말풍선. 그림자 · 입체 꾸밈은 넣지 않는다.
struct SpeechBubbleShape: Shape {
    var cornerRadius: CGFloat = 28
    var tail: CGFloat = 18

    func path(in rect: CGRect) -> Path {
        let body = CGRect(x: rect.minX, y: rect.minY, width: rect.width, height: rect.height - tail)
        let path = Path(roundedRect: body, cornerRadius: min(cornerRadius, body.height / 2), style: .continuous)
        let left = body.minX + cornerRadius + 8
        // 꼬리는 몸통과 살짝 겹쳐 그린 뒤 하나로 합친다 (겹친 자리에 틈이 보이지 않게).
        var tailPath = Path()
        tailPath.move(to: CGPoint(x: left, y: body.maxY - 2))
        tailPath.addLine(to: CGPoint(x: left + tail * 1.2, y: body.maxY - 2))
        tailPath.addLine(to: CGPoint(x: left, y: rect.maxY))
        tailPath.closeSubpath()
        return path.union(tailPath)
    }
}

/// 주접 한마디가 담긴 노란 말풍선. 길거나 글씨가 크면 먼저 줄어들고, 그래도 안 들어가면 안에서 스크롤한다.
struct QuoteBubble: View {
    let text: String
    /// 큰 것부터 대 본다. 줄을 쓴 그대로(줄바꿈 한 번) 담을 수 있는 가장 큰 글씨를 고른다.
    var styles: [Font.TextStyle] = [.largeTitle, .title, .title2, .title3]
    private let shape = SpeechBubbleShape()
    /// 글씨를 키워 쓰는 사람에게는 줄을 지키려 글씨를 줄이지 않는다 — 큰 글씨 그대로 줄을 접는다.
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        let keepsSize = typeSize > .large
        ViewThatFits {
            if !keepsSize {
                ForEach(styles, id: \.self) { style in
                    label(style).fixedSize()
                }
            }
            // 한 줄에 안 들어가는 긴 문구나 큰 글씨 설정이면 줄을 접는다. 그래도 넘치면 말풍선 안에서 스크롤한다.
            ViewThatFits(in: .vertical) {
                ForEach(keepsSize ? styles : Array(styles.suffix(2)), id: \.self) { style in
                    wrapped(style)
                }
                ScrollView { wrapped(styles.last ?? .title3) }
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 36)
        .padding(.bottom, 36 + shape.tail)
        .frame(maxWidth: .infinity)
        .background(JujobTheme.bubble, in: shape)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(verbatim: text.replacingOccurrences(of: "\n", with: " ")))
        // 길게 눌러 복사해 메시지로 보낼 수 있게. VoiceOver 에서는 같은 일을 동작으로.
        .contextMenu {
            Button { UIPasteboard.general.string = text } label: { Label("복사", systemImage: "doc.on.doc") }
        }
        .accessibilityAction(named: Text("복사")) { UIPasteboard.general.string = text }
    }

    private func wrapped(_ style: Font.TextStyle) -> some View {
        label(style)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity)
    }

    private func label(_ style: Font.TextStyle) -> some View {
        Text(verbatim: text)
            .font(.system(style, design: .rounded, weight: .heavy))
            .lineSpacing(4)
            .multilineTextAlignment(.center)
            .foregroundStyle(JujobTheme.plum)
    }
}
