//
//  JujobApp.swift
//  Jujob
//
//  Created by hyunho lee on 2023/07/04.
//

import SwiftUI
import WidgetKit
import LeeoKit

@main
struct JujobApp: App {
    @StateObject private var manager = WidgetManager()
    @AppStorage(OnboardingView.seenKey) private var hasSeenOnboarding = false
    /// 친구가 링크로 보낸 주접 (→ ClipInvite.swift)
    @State private var gift: ClipInvite?

    init() {
        // 저장소를 읽기 전에 먼저: 백업 금고(예약된 복원 · 매일/업데이트 직전 백업) · 실행 횟수 · 크래시 진단 · 사용 통계
        LeeoKit.bootstrap(JujobSpec.self)
        // 쓰던 사람은 첫 실행 안내를 건너뛴다. 되살린 저장소를 보고, 위젯 설정을 읽기 전에.
        OnboardingView.markSeenForExistingUsers()
    }

    var body: some Scene {
        return WindowGroup {
            Group {
                if hasSeenOnboarding || OnboardingView.isStagedLaunch {
                    // 답장 · 축하 · 할인 배너 · 페이월은 본 화면에 달려 있어 안내가 끝난 뒤에 뜬다.
                    MainContentView(manager: manager)
                        // 개발자가 보낸 의견에 답장하면, 앱이 앞으로 올 때 답장을 시트로 보여 준다 (LeeoKit).
                        .leeoFeedbackReplyNotice(JujobSpec.self)
                        // 유료가 되면 축하, 모든 사용자가 한 번은 감사를 받는다 (LeeoKit).
                        .leeoCelebrations(appName: JujobSpec.displayName)
                        // 주접을 즐겨찾기에 담은 뒤 즐겁게 쓰는지 한 번 묻는다 (만족 → 리뷰, 아쉬움 → 의견, LeeoKit).
                        .leeoSatisfactionCheck(JujobSpec.self)
                } else {
                    // 처음 연 사람: 오늘의 주접 받아 보기 → 홈 화면에 두기 (→ OnboardingView)
                    OnboardingView(manager: manager) { hasSeenOnboarding = true }
                }
            }
            // 아이폰 듀오: 창 크기로 접힘을 재서 아래로 흘린다. 시트 · 알림창도 접힌 선을 비킨다 (LeeoKit Fold).
            .foldAware()
            // 친구가 보낸 주접 — 앱이 깔려 있으면 앱 클립 대신 여기로 온다. 앱 클립에서 받고 앱을 깔았으면 처음 열 때 꺼낸다.
            .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { activity in
                if let invite = ClipInvite(url: activity.webpageURL) { gift = invite }
            }
            .task { if gift == nil { gift = ClipInvite.takeFromClip() } }
            .sheet(item: $gift) { invite in
                NavigationStack {
                    CheerGiftView(invite: invite, replyFrom: UserPreferencesManager.shared.userName)
                        .toolbar { CloseToolbarButton() }
                }
                .presentationDragIndicator(.visible)
            }
            .onReceive(NotificationCenter.default.publisher(for: UIApplication.willResignActiveNotification)) { _ in
                WidgetCenter.shared.reloadAllTimelines()
            }
            // 아침 주접 알림을 앞으로 두 주 치로 다시 채운다 — 앱이 앞으로 올 때마다, 이름을 바꾸면 그 이름으로
            .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { _ in
                MorningCheer.refresh()
            }
            .onReceive(UserPreferencesManager.shared.$userName.dropFirst().receive(on: DispatchQueue.main)) { _ in
                MorningCheer.refresh()
            }
            // 팁 상품을 불러오고 끝나지 않은 팁을 마저 센다 (팁은 Pro 의 LeeoStore 와 따로 혼자)
            .task { await JujobSpec.tipJar.startStandalone() }
            // 즐겨찾기한 주접을 Spotlight 에 맞춘다 — 켤 때 한 번, 바꿀 때마다 (→ CheerIntents.swift)
            .onReceive(UserPreferencesManager.shared.$favoriteQuotes) { FavoriteCheerEntity.reindex($0) }
        }
    }
}
