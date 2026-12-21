//
//  SettingsView.swift
//  Jujob
//
//  설정: 맨 위 요금제와 응원(Pro · 내 회원 카드 · 응원하기 · 선물하기), 이름 설정, 위젯 올리는 방법, 앞으로 만들 기능, Siri와 단축어,
//  개발자에게 문의(피드백 보내기 · 백업 및 복원 포함).
//

import SwiftUI
import LeeoKit

struct SettingsView: View {
    @ObservedObject private var preferences = UserPreferencesManager.shared
    @ObservedObject private var pro = JujobPro.shared
    /// 이 시트가 떠 있는 동안의 페이월은 여기 위에 띄운다(위젯 꾸미기와 같은 방식).
    @State private var paywall: ProMoment?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {
                    // 요금제와 응원 - 설정 맨 위. 선물 상품은 JujobSpec 에 늘 적혀 있어 first · last 가 있다.
                    let gifts = JujobPro.shared.store.gifts
                    if let first = gifts.first, let last = gifts.last {
                        JujobPlanCard(first: first, last: last, gifts: gifts)
                    }

                    VStack(spacing: 18) {
                        NavigationLink {
                            UserNameSettingView()
                        } label: {
                            SettingsRow(icon: "person.circle", title: Text("이름 설정"), value: preferences.userName)
                        }
                        Divider()
                        // 아침마다 주접 한마디 알림 (→ MorningCheer.swift)
                        MorningCheerRow()
                        Divider()
                        NavigationLink {
                            TutorialContentView()
                        } label: {
                            SettingsRow(icon: "info.circle", title: Text("Tutorial"))
                        }
                        Divider()
                        // 앞으로 만들 기능 (LeeoKit)
                        NavigationLink {
                            // 이 화면의 글자색 · 단추 모양을 물려주지 않는다 (LeeoKit 화면은 제 바탕에 제 색으로)
                            LeeoRoadmapView<JujobSpec>()
                                .foregroundStyle(.primary)
                                .buttonStyle(.automatic)
                        } label: {
                            SettingsRow(icon: "map", title: Text(LeeoRoadmapText.entry))
                        }
                        Divider()
                        // Siri와 단축어 — 무엇을 말하면 되는지 (LeeoKit, 문구 원본은 CheerIntents.swift)
                        NavigationLink {
                            LeeoShortcutsView(appName: JujobSpec.displayName)
                                .foregroundStyle(.primary)
                                .buttonStyle(.automatic)
                        } label: {
                            SettingsRow(icon: "square.2.layers.3d", title: Text(LeeoShortcutsText.entry))
                        }
                        Divider()
                        // 함께 쓰는 앱 - 같은 사람이 만든 다른 앱 (LeeoKit)
                        NavigationLink {
                            LeeoFamilyView<JujobSpec>()
                                .foregroundStyle(.primary)
                                .buttonStyle(.automatic)
                        } label: {
                            SettingsRow(icon: "square.grid.2x2", title: Text(LeeoFamilyText.entry))
                        }
                        Divider()
                        // 내 데이터는 어디에 — 무엇이 어디에 있는지, 개발자에게 보내는 것을 끄는 스위치 (LeeoKit)
                        NavigationLink {
                            LeeoDataPromiseView<JujobSpec>()
                                .foregroundStyle(.primary)
                                .buttonStyle(.automatic)
                        } label: {
                            SettingsRow(icon: "lock.shield", title: Text(LeeoDataPromiseText.entry))
                        }
                        if let url = LeeoShareText.appStoreURL(appStoreID: JujobSpec.appStoreID) {
                            Divider()
                            ShareLink(item: url, message: Text(LeeoShareText.message(appName: JujobSpec.displayName))) {
                                SettingsRow(icon: "square.and.arrow.up", title: Text(LeeoShareText.entry))
                            }
                        }
                    }
                    .padding()
                    .jujobCard()

                    VStack(alignment: .leading, spacing: 10) {
                        Text("개발자에게 문의")
                            .font(.callout.weight(.bold))
                            .accessibilityAddTraits(.isHeader)
                        VStack(spacing: 18) {
                            // 앱 안에서 의견 · 버그 신고 보내기 (LeeoKit, 답장은 홈에서 시트로 뜬다)
                            NavigationLink {
                                LeeoFeedbackView<JujobSpec>()
                                    .foregroundStyle(.primary)
                                    .buttonStyle(.automatic)
                            } label: {
                                SettingsRow(icon: "envelope.badge", title: Text("피드백 보내기"))
                            }
                            // 보낸 의견과 개발자의 답장 (LeeoKit) — 보낸 적이 없으면 줄이 없다
                            if !LeeoFeedbackService(spec: JujobSpec.self).sentFeedback.isEmpty {
                                Divider()
                                LeeoSentFeedbackRow<JujobSpec>()
                            }
                            if let id = JujobSpec.appStoreID, let url = LeeoReviewRequest.writeReviewURL(appStoreID: id) {
                                Divider()
                                Link(destination: url) {
                                    SettingsRow(icon: "star.bubble", title: Text("리뷰 남기기"))
                                }
                            }
                            Divider()
                            Link(destination: URL(string: "mailto:leeo@kakao.com")!) {
                                SettingsRow(icon: "envelope", title: Text("이메일로 문의하기"))
                            }
                            Divider()
                            Link(destination: URL(string: "https://instagram.com/lee25_ios")!) {
                                SettingsRow(icon: "paperplane", title: Text("인스타그램 DM (@lee25_ios)"))
                            }
                            // 백업 및 복원 — 매일 · 업데이트 직전 떠 둔 백업에서 되살린다
                            JujobVaultRow()
                        }
                        .padding()
                        .jujobCard()
                    }
                }
                .padding(20)
            }
            .buttonStyle(.plain)
            .jujobScreen()
            .navigationTitle("설정")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { CloseToolbarButton() }
        }
        .sheet(item: $paywall) { ProPaywallView(moment: $0) }
        .onReceive(pro.paywallRequests) { paywall = $0 }
    }
}

/// 설정 묶음의 한 줄: 아이콘 · 이름 · (값) · 꺾쇠.
struct SettingsRow: View {
    let icon: String
    let title: Text
    var value: String = ""

    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 18))
                .frame(width: 28)
                .accessibilityHidden(true)
            title
                .multilineTextAlignment(.leading)
            Spacer()
            if !value.isEmpty {
                Text(verbatim: value)
                    .foregroundStyle(JujobTheme.cardSub)
                    .lineLimit(1)
                    .allowsTightening(true)
            }
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(JujobTheme.cardSub)
                .accessibilityHidden(true)
        }
        .foregroundStyle(JujobTheme.ink)
        .frame(minHeight: 28)
        .contentShape(Rectangle())
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}

/// 설정 맨 위 '요금제와 응원' 묶음: Pro → 내 회원 카드 → 개발자 응원하기 → 선물하기.
/// Pro 줄은 아직 Pro 가 아닐 때만, 회원 카드는 등급이 있을 때만(무료 · 응원 전에는 없다) 선다.
/// 팁 · 선물 상품은 앱이 뜬 뒤에 온다. 엔진을 따로 지켜보고, 설 줄이 하나도 없으면 묶음째 그리지 않는다.
private struct JujobPlanCard: View {
    @ObservedObject private var pro = JujobPro.shared
    @ObservedObject private var membership = LeeoMembership.shared
    @ObservedObject private var tipJar = JujobSpec.tipJar
    @ObservedObject var first: LeeoGiftStore
    @ObservedObject var last: LeeoGiftStore
    let gifts: [LeeoGiftStore]

    private var hasGift: Bool {
        gifts.contains { $0.isAvailable || $0.pendingCount > 0 || !$0.sentGifts.isEmpty }
    }

    var body: some View {
        let showsPro = !pro.hasPro
        let grade = membership.grade
        if showsPro || grade != nil || tipJar.isAvailable || hasGift {
            VStack(alignment: .leading, spacing: 10) {
                Text(LeeoTipText.planSection)
                    .font(.callout.weight(.bold))
                    .accessibilityAddTraits(.isHeader)
                VStack(spacing: 18) {
                    // Pro 요금제 - 누르면 페이월(설정 시트 위에 뜬다)
                    if showsPro {
                        Button { pro.present(.settings) } label: {
                            SettingsRow(icon: "sparkles", title: Text("오늘의 주접 Pro"))
                        }
                    }
                    // 내 회원 카드 - 요금제 · 응원 중 높은 쪽의 등급 (LeeoKit)
                    if let grade {
                        if showsPro { Divider() }
                        NavigationLink {
                            LeeoMemberCardView<JujobSpec>()
                                .foregroundStyle(.primary)
                                .buttonStyle(.automatic)
                        } label: {
                            SettingsRow(icon: "creditcard.fill", title: Text(LeeoMemberCardText.entry), value: grade.title)
                        }
                    }
                    // 개발자 응원하기 - 판매 중인 팁이 있어야 선다
                    JujobTipJarRow(leadingDivider: showsPro || grade != nil)
                    // Pro 선물하기 - 선물 상품이 App Store 에서 와야 선다
                    JujobGiftRow(first: first, last: last, gifts: gifts,
                                 leadingDivider: showsPro || grade != nil || tipJar.isAvailable)
                }
                .padding()
                .jujobCard()
            }
        }
    }
}

/// '요금제와 응원' 묶음에 서는 Pro 선물하기 줄. 들어가면 기간(1개월 · 1년)을 고르고 선물한다(LeeoKit `LeeoGiftPickerView`).
/// ⚠️ 상품이 App Store 에서 와야 줄이 선다(`isAvailable`). 이미 보냈거나 결제만 되고 코드를 못 받은 선물이 있으면 늘 선다.
/// ⚠️ 선물 엔진은 따로 지켜본다 — 상품은 앱이 뜬 뒤에 온다. 적힌 순서대로 불러오므로 마지막이 오면 다 온 것이다.
/// ⚠️ 문구는 모두 LeeoKit 카탈로그(`LeeoGiftText`)에 있다.
private struct JujobGiftRow: View {
    @ObservedObject var first: LeeoGiftStore
    @ObservedObject var last: LeeoGiftStore
    let gifts: [LeeoGiftStore]
    /// 묶음의 첫 줄이면 위 구분선을 긋지 않는다.
    var leadingDivider = true
    @State private var showSupport = false

    private var senders: [LeeoGiftStore] {
        gifts.filter { $0.isAvailable || $0.pendingCount > 0 || !$0.sentGifts.isEmpty }
    }

    var body: some View {
        let senders = self.senders
        if !senders.isEmpty {
            VStack(spacing: 20) {
                if leadingDivider { Divider() }
                NavigationLink {
                    LeeoGiftPickerView<JujobSpec>(gifts: senders, showsRedeemLink: false,
                                                  onContactSupport: { showSupport = true })
                        .foregroundStyle(.primary)
                        .buttonStyle(.automatic)
                        .sheet(isPresented: $showSupport) {
                            NavigationStack {
                                LeeoFeedbackView<JujobSpec>(initialType: .bug,
                                                            extraInfo: gifts.flatMap(\.supportLines),
                                                            initialCategory: .purchase)
                            }
                        }
                } label: {
                    SettingsRow(icon: "gift", title: Text(LeeoGiftText.sendEntry))
                }
            }
        }
    }
}
