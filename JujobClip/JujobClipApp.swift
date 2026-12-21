//
//  JujobClipApp.swift
//  JujobClip
//
//  친구가 보낸 링크를 누르면 앱 없이 열린다. 보낸 사람이 고른 주접 한마디를 받고, 한 번 눌러 돌려준다.
//  받은 주접은 담아 두었다가 앱을 받으면 그대로 뜬다 (→ ClipInvite.swift).
//

import StoreKit
import SwiftUI

@main
struct JujobClipApp: App {
    @State private var invite: ClipInvite?

    var body: some Scene {
        WindowGroup {
            ClipView(invite: invite)
                .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { open($0.webpageURL) }
                .onOpenURL { open($0) }
                #if DEBUG
                // 시뮬레이터 확인용: simctl 로 띄우면 링크가 활동으로 오지 않아 환경 변수에서 읽는다.
                .task { if invite == nil { open(ProcessInfo.processInfo.environment["_XCAppClipURL"].flatMap(URL.init(string:))) } }
                #endif
        }
    }

    private func open(_ url: URL?) {
        guard let found = ClipInvite(url: url) else { return }
        invite = found
        found.keepForApp()
    }
}

struct ClipView: View {
    let invite: ClipInvite?
    /// 링크 없이 열리면(App Store 카드의 '열기') 아무 주접 하나를 보여 준다.
    @State private var fallback = ClipInvite.random()
    @State private var showsStore = false

    var body: some View {
        CheerGiftView(invite: invite ?? fallback)
            .id(invite?.id ?? fallback.id)
            .safeAreaInset(edge: .bottom) {
                Button { showsStore = true } label: {
                    Label("전체 앱 받기", systemImage: "arrow.down.circle.fill")
                }
                .buttonStyle(JujobSmallButtonStyle())
                .frame(maxWidth: 520)
                .padding(.horizontal, 20)
                .padding(.bottom, 8)
            }
            .background(JujobTheme.background.ignoresSafeArea())
            .appStoreOverlay(isPresented: $showsStore) { SKOverlay.AppClipConfiguration(position: .bottom) }
    }
}
