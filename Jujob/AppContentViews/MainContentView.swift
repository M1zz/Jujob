//
//  MainContentView.swift
//  Quotes
//
//  Created by Apps4World on 10/8/20.
//
//  홈: 큰 노란 말풍선 하나가 주인공이다. 위에는 연속 기록 한 줄과 설정, 말풍선 아래에 하트 · 공유와 순간 고르기,
//  맨 아래에 "주접 한 번 더" 와 작은 단추 둘(모아 둔 주접 · 위젯 꾸미기).
//

import SwiftUI
import LeeoKit

/// 홈에서 띄우는 시트
enum PresentationType: Identifiable, Hashable {
    /// 즐겨찾기 + 히스토리 (두 칸 전환)
    case saved(SavedQuotesView.Tab)
    /// 위젯 미리보기와 글꼴 · 색 · 배경 · 정렬 · 새로고침 주기
    case widgetSetup
    case achievements
    case settings
    case userNameSetting
    case paywall(ProMoment)
    case graduation
    case tutorial
    case photoPicker
    case fontPicker
    var id: Int { hashValue }
}

/// Main screen for the app
struct MainContentView: View {
    @ObservedObject var manager: WidgetManager
    @ObservedObject private var pro = JujobPro.shared
    @ObservedObject private var preferences = UserPreferencesManager.shared
    @Environment(\.scenePhase) private var scenePhase
    @State private var actionSheet: PresentationType?
    // 아이폰 듀오: 펴면 한쪽에 말풍선, 다른 쪽에 순간 고르기와 단추 (LeeoKit Fold)
    @Environment(\.foldLayout) private var fold
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.accessibilityDifferentiateWithoutColor) private var differentiateWithoutColor

    var body: some View {
        // 접혀 있거나 보통 아이폰이면 한 화면에 다 그린다.
        FoldSplitView {
            // 보통은 한 화면에 꼭 맞고, 글씨를 크게 써서 넘치면 그때만 스크롤한다 (글자가 잘리지 않게).
            GeometryReader { geometry in
                ScrollView {
                    VStack(spacing: 0) {
                        if !fold.isUnfolded { bubblePane }
                        controls
                    }
                    .frame(minHeight: geometry.size.height)
                }
                .scrollBounceBehavior(.basedOnSize)
            }
            .jujobScreen()
        } result: {
            bubblePane.jujobScreen()
        }
        // 피사계 심도: 시트가 뜬 동안 홈이 살짝 물러난다 (LeeoCamera).
        .leeoDepth(actionSheet != nil)
        .sheet(item: $actionSheet) { item in
            switch item {
            case .saved(let tab):
                SavedQuotesView(widgetManager: manager, tab: tab)
            case .widgetSetup:
                WidgetSetupView(manager: manager)
            case .achievements:
                AchievementsView()
            case .settings:
                SettingsView()
            case .userNameSetting:
                NavigationStack {
                    UserNameSettingView().toolbar { CloseToolbarButton() }
                }
            case .paywall(let moment):
                ProPaywallView(moment: moment)
            case .graduation:
                ProGraduationSheet().onAppear { pro.markGraduationOffered() }
            case .tutorial:
                NavigationStack {
                    TutorialContentView().toolbar { CloseToolbarButton() }
                }
            case .photoPicker:
                LocalPhotoGallery(manager: manager)
            case .fontPicker:
                FontsListView(manager: manager)
            }
        }
        .presentationDragIndicator(.visible)
        // Spotlight 에서 즐겨찾는 주접을 누르면 즐겨찾기를 연다 (→ CheerIntents.swift)
        .onReceive(JujobRouter.shared.$showFavorites.filter { $0 }) { _ in
            JujobRouter.shared.showFavorites = false
            actionSheet = .saved(.favorites)
        }
        // 주접을 즐겨찾기에 새로 담은 순간(홈 · 저장함 어디서든) — 리뷰를 물어도 되는 때의 근거 (LeeoKit)
        .onChange(of: preferences.favoriteQuotes.count) { old, new in
            if new > old { LeeoEngagement.shared.registerSignificantEvent() }
        }
        // 주접이 바뀌면 VoiceOver 가 새 한마디를 읽어 준다 (말풍선은 그대로 있고 글만 바뀌어 저절로는 안 읽는다).
        .onChange(of: manager.currentQuote.text) {
            AccessibilityNotification.Announcement(manager.getCustomizedQuoteText()).post()
        }
        // 페이월은 한 번에 한 곳에서만 뜬다. 위젯 꾸미기 · 설정이 떠 있으면 그 화면이 제 위에 띄우고, 아니면 여기서 띄운다.
        .onReceive(pro.paywallRequests) {
            if actionSheet != .widgetSetup, actionSheet != .settings { actionSheet = .paywall($0) }
        }
        // 할인 기간이면 앱을 연 뒤 한 번 할인 배너를 띄운다. 단추는 Pro 요금제를 연다 (LeeoKit).
        .leeoSaleBanner { pro.present(.sale) }
        .onReceive(pro.graduationRequests) { if actionSheet == nil { actionSheet = .graduation } }
        // 권한이 바뀌면 미리보기도 같은 모양으로 그린다 (위젯에는 JujobPro 가 App Group 으로 비춘다).
        .onReceive(pro.$isOpen) { manager.isPremiumUser = $0 }
        // 켤 때와 다시 앞에 올 때마다 영수증 · 상품을 다시 읽는다. 구독 졸업 때가 됐으면 여기서 뜬다.
        .onChange(of: scenePhase, initial: true) { _, phase in
            if phase == .active { Task { await pro.refresh() } }
        }
        #if DEBUG
        .onAppear { applyScreenshotDemo() }
        #endif
    }

    #if DEBUG
    /// 스토어 스크린샷용: 실행 인자 `-JujobDemo main|favorites|history|achievements|name|widget|settings|paywall|mood`
    /// (`-JujobDemoName <이름>` 은 이름 넣기, `-JujobDemoMood <갈래 저장 키>` 는 고른 순간에 쓴다)
    private func applyScreenshotDemo() {
        let defaults = UserDefaults.standard
        guard let screen = defaults.string(forKey: "JujobDemo") else { return }
        UserPreferencesManager.shared.loadScreenshotDemo(name: defaults.string(forKey: "JujobDemoName") ?? "")
        var quote = QuotesManager.quotes[8]
        if let mood = QuoteCategory(rawValue: defaults.string(forKey: "JujobDemoMood") ?? ""),
           let first = QuotesManager.quotes(in: mood).first {
            quote = first
        }
        manager.currentQuoteCategory = quote.category
        manager.currentQuote = quote
        let sheets: [String: PresentationType] = [
            "favorites": .saved(.favorites), "history": .saved(.history),
            "achievements": .achievements, "name": .userNameSetting,
            "widget": .widgetSetup, "settings": .settings,
            "paywall": .paywall(.font("Marker Felt")), "paywallStreak": .paywall(.streak)
        ]
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { actionSheet = sheets[screen] }
    }
    #endif

    // MARK: - 말풍선 쪽

    /// 연속 기록 한 줄 · 설정, 오늘의 주접 말풍선, 하트 · 공유.
    private var bubblePane: some View {
        VStack(spacing: 0) {
            topBar
            Spacer(minLength: 8)
            QuoteBubble(text: manager.getCustomizedQuoteText())
                // VoiceOver 로 말풍선에 머문 채 다음 주접 · 즐겨찾기를 한다 (위아래로 쓸어 고른다).
                .accessibilityAction(named: Text("주접 한 번 더")) { manager.showAnotherQuote() }
                .accessibilityAction(named: Text("즐겨찾기")) {
                    preferences.toggleFavorite(quoteText: manager.currentQuote.text)
                }
                .padding(.horizontal, 20)
                .layoutPriority(1)
            bubbleActions
            Spacer(minLength: 8)
        }
    }

    private var topBar: some View {
        HStack(spacing: 12) {
            // 불꽃은 꾸밈이라 단추 밖에 둔다 — 단추 글자와 겹치면 대비 점검에서 주황 그림이 글자로 잡힌다.
            Text(verbatim: "🔥")
                .font(.headline)
                .accessibilityHidden(true)
                .onTapGesture { actionSheet = .achievements }
                .padding(.trailing, -6)
            Button { actionSheet = .achievements } label: {
                streakLine
                    .font(.headline)
                    .contentTransition(.numericText())
                    .animation(reduceMotion ? nil : .default, value: preferences.dailyStreak.currentStreak)
                    .multilineTextAlignment(.leading)
                    .frame(minHeight: 44)
                    .contentShape(Rectangle())
            }
            .accessibilityHint(Text("나의 기록"))
            .accessibilityAddTraits(.isButton)
            Spacer(minLength: 0)
            Button { actionSheet = .settings } label: {
                Image(systemName: "gearshape.fill")
                    .font(.title3)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel(Text("설정"))
        }
        .buttonStyle(.plain)
        .padding(.leading, 20)
        .padding(.trailing, 10)
        .padding(.top, 4)
    }

    /// "12일째 주접 중". 아직 하루도 쌓이지 않았으면 들어갈 곳의 이름만.
    private var streakLine: Text {
        let days = preferences.dailyStreak.currentStreak
        return days > 0 ? Text("\(days)일째 주접 중") : Text("나의 기록")
    }

    private var bubbleActions: some View {
        let quote = manager.currentQuote.text
        let isFavorite = preferences.isFavorite(quoteText: quote)
        return HStack(spacing: 4) {
            Spacer()
            Button { preferences.toggleFavorite(quoteText: quote) } label: {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .font(.title2)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel(Text("즐겨찾기"))
            .accessibilityInputLabels([Text("즐겨찾기"), Text("하트")])
            .accessibilityAddTraits(isFavorite ? .isSelected : [])
            .sensoryFeedback(.selection, trigger: isFavorite)
            // 이 한마디만 내보내기. 공유 시트에서 클립키보드를 고르면 새 문구로 담긴다.
            ShareLink(item: manager.getCustomizedQuoteText()) {
                Image(systemName: "square.and.arrow.up")
                    .font(.title2)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel(Text("이 주접 공유"))
            .accessibilityInputLabels([Text("이 주접 공유"), Text("공유")])
            // 친구에게 보내기 — 앱 없이 열리는 링크로 이 주접이 간다 (→ ClipInvite.swift)
            if let invite = ClipInvite(text: quote, from: preferences.userName) {
                ShareLink(item: invite.url, message: Text("주접 한마디 보내요")) {
                    Image(systemName: "gift")
                        .font(.title2)
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel(Text("친구에게 이 주접 보내기"))
                .accessibilityInputLabels([Text("친구에게 이 주접 보내기"), Text("선물")])
            }
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 20)
        .padding(.top, 2)
    }

    // MARK: - 고르는 쪽

    /// 순간 고르기 한 줄과 아래 단추 셋.
    private var controls: some View {
        VStack(spacing: 14) {
            if fold.isUnfolded { Spacer(minLength: 0) }
            momentPicker
            VStack(spacing: 8) {
                Button("주접 한 번 더") { manager.showAnotherQuote() }
                    .buttonStyle(JujobPrimaryButtonStyle())
                    .accessibilityInputLabels([Text("주접 한 번 더"), Text("다음")])
                    .sensoryFeedback(.impact(weight: .light), trigger: manager.currentQuote.text)
                // 큰 글씨면 위아래로 쌓는다.
                smallButtonLayout { smallButtons }
                .buttonStyle(JujobSmallButtonStyle())
            }
            .padding(.horizontal, 20)
        }
        .padding(.bottom, 12)
    }

    private var smallButtonLayout: AnyLayout {
        typeSize.isAccessibilitySize ? AnyLayout(VStackLayout(spacing: 8)) : AnyLayout(HStackLayout(spacing: 8))
    }

    @ViewBuilder private var smallButtons: some View {
        Button("모아 둔 주접") { actionSheet = .saved(.favorites) }
        Button("위젯 꾸미기") { actionSheet = .widgetSetup }
    }

    private var momentPicker: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("지금 어떤 순간이에요?")
                .font(.subheadline.weight(.bold))
                .padding(.horizontal, 20)
                .accessibilityAddTraits(.isHeader)
            ScrollViewReader { proxy in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(QuoteCategory.allCases) { category in
                            momentChip(category).id(category)
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .onAppear { proxy.scrollTo(manager.currentQuoteCategory, anchor: .center) }
                .onChange(of: manager.currentQuoteCategory) { _, category in
                    withAnimation { proxy.scrollTo(category, anchor: .center) }
                }
            }
        }
    }

    private func momentChip(_ category: QuoteCategory) -> some View {
        let selected = manager.currentQuoteCategory == category
        return Button {
            manager.currentQuoteCategory = category
            manager.showAnotherQuote()
        } label: {
            // 고른 칸은 색으로만 다르다 — 색 없이 구별을 켜면 체크 표시를 붙인다.
            HStack(spacing: 4) {
                if selected && differentiateWithoutColor {
                    Image(systemName: "checkmark").accessibilityHidden(true)
                }
                Text(verbatim: "\(category.emoji) \(category.displayName)")
            }
                .font(.subheadline.weight(.bold))
                .foregroundStyle(selected ? JujobTheme.plum : JujobTheme.ink)
                .padding(.horizontal, 14)
                .frame(minHeight: 44)
                .background(selected ? JujobTheme.bubble : JujobTheme.chip, in: Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(category.displayName))
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

// MARK: - Render preview UI
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        MainContentView(manager: WidgetManager())
    }
}
