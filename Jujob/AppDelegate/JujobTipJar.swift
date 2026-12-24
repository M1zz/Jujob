//
//  JujobTipJar.swift
//  Jujob
//
//  앱의 계약(JujobSpec), 개발자 응원하기(팁), 백업 금고.
//

import SwiftUI
import LeeoKit

/// 켜는 것은 앱 시작의 `LeeoKit.bootstrap` 한 줄(→ JujobApp): 백업 금고 · 실행 횟수(리뷰 요청의 근거) ·
/// 크래시 진단 · 사용 통계. 그 밖에 팁, Pro(`JujobPro`), 설정의 의견 보내기가 이 계약을 쓴다.
enum JujobSpec: LeeoAppSpec {
    static let appName = "오늘의 주접"
    static let developerEmail = "leeo@kakao.com"
    /// App Store 숫자 ID — 친구에게 소개하기 링크 · 리뷰 남기기가 쓴다. 없으면 두 줄이 설정에 서지 않는다.
    static let appStoreID: String? = "6450839961"
    static let feedback = LeeoFeedbackConfig(
        containerIdentifier: "iCloud.com.Ysoup.FeedbackHub",
        appIdentifier: "com.leeo.JuJob"
    )
    static let legal = LeeoLegalConfig(
        privacyURL: URL(string: "https://m1zz.github.io/Jujob/ko/privacy.html")!,
        supportURL: URL(string: "https://m1zz.github.io/Jujob/ko/support.html")!
    )
    /// **주접은 전부 무료, 위젯을 내 홈 화면에 어울리게 꾸미는 것은 Pro.**
    ///
    /// 무료 · Pro 두 칸. Pro 는 주 · 월 · 연 구독(한 구독 그룹)과 평생, 구독 졸업 평생.
    /// 무엇이 열리는지는 `ProGate`, 상품 ID 는 `ProProduct`, 열려 있는지는 `JujobPro.isOpen` 한 곳에 있다.
    /// 유료 다운로드(₩3,300)였던 1.0.5(빌드 5)까지 받은 사람은 Pro 평생이다(`JujobPro.lastPaidBuild`).
    static let monetization = LeeoMonetization.freemiumSubscription(
        LeeoSubscriptionConfig(
            productIDs: ProProduct.all,
            // 자체 약관이 없으므로 애플 표준 사용권 계약(EULA)을 건다.
            termsURL: URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!,
            gate: LeeoGatePolicy(proOnly: Set(ProGate.allCases.map(\.rawValue))),
            cacheSuiteName: "group.com.leeo.JuJob",
            // 선물하기 — Pro 1개월 · 1년 구독 선물. 보내는 사람이 소모성 선물 상품을 사면 허브 공개 DB 의
            // 오퍼 코드 묶음에서 한 장을 App Store 사용 링크로 보낸다. 여는 것은 App Store 다(지침 3.1.1).
            // ⚠️ 선물 상품은 productIDs 에 넣지 않는다. 넣으면 선물을 산 사람이 Pro 가 된다.
            moreGifts: [
                (ProProduct.giftMonthly, ProProduct.monthly, LeeoGiftTerm.month),
                (ProProduct.giftYearly, ProProduct.yearly, .year),
            ].map { gift, grants, term in
                LeeoGiftConfig(productID: gift, grantsProductID: grants,
                               containerIdentifier: "iCloud.com.Ysoup.FeedbackHub",
                               sellsGifts: true, term: term)
            }))

    /// 앞으로 만들 기능 (설정 ▸ 앞으로 만들 기능).
    /// 새 디자인(노란 말풍선 홈) — 미리 써 보기로 먼저 열었다가 2026.51.1 에 모두에게 냈다.
    static var roadmap: [LeeoRoadmapItem] {[
        .newDesign(status: .shipped("2026.51.1")),
        .init(id: "gift.clip", status: .shipped("2026.52.2"),
              title: NSLocalizedString("친구에게 링크로 주접 보내기", comment: "Roadmap item: send a compliment to a friend as a link that opens an App Clip"),
              detail: NSLocalizedString("고른 주접을 링크로 보내면 친구는 앱 없이 바로 받아 보고, 한 번 눌러 돌려줄 수 있어요", comment: "Roadmap item detail: compliment link opens an App Clip")),
        .init(id: "morning.cheer", status: .building,
              title: NSLocalizedString("아침마다 주접 한마디", comment: "Roadmap item: daily morning compliment notification"),
              detail: NSLocalizedString("고른 시각에 주접 한마디를 알림으로 보내 드려요", comment: "Roadmap item detail: daily morning compliment notification")),
        .init(id: "widget.lockscreen", status: .shipped("2026.50.1"),
              title: NSLocalizedString("잠금화면 위젯", comment: "Roadmap item"),
              detail: NSLocalizedString("잠금화면에서도 오늘의 주접을 볼 수 있어요", comment: "Roadmap item detail")),
    ]}

    /// 익명 사용 통계 — 하루 한 번 연 날 · 사용현황 · 페이월 퍼널을 피드백 허브로 (→ LeeoKit.bootstrap)
    static let analytics: any LeeoAnalytics = LeeoUsageAnalytics(spec: JujobSpec.self)

    /// 백업 금고가 함께 떠 두는 공유 저장소 (위젯과 나누는 설정 · 기록).
    static let appGroups = ["group.com.leeo.JuJob"]
    /// 고마운 사람이 조금 더 내고 싶을 때 내는 곳. 소모성 상품 셋, 작은 것부터.
    /// Pro 의 LeeoStore 와 따로 혼자 받는다 — 지금까지 센 팁이 이 기기의 기본 저장소에 있다.
    /// ⚠️ 기능을 여는 상품이 아니다 — `ProProduct` 에 넣지 않는다.
    @MainActor static let tipJar = LeeoTipJar(config: LeeoTipJarConfig(productIDs: [
        "com.leeo.JuJob.tip.small",
        "com.leeo.JuJob.tip.medium",
        "com.leeo.JuJob.tip.large",
    ]))
}

/// 팁을 부탁할 만한 순간 — 주접을 받은 날 수. 그날 처음 볼 때 하루씩 는다(`DailyStreak.totalDaysViewed`).
enum JujobTipMoments {
    /// 주접을 받은 날 수. 큰 것부터.
    static let days = [100, 30, 7]

    /// 넘어선 순간, 인상적인 것부터.
    static func reached(daysViewed count: Int) -> [LeeoTipMoment] {
        days.filter { count >= $0 }.map { threshold in
            LeeoTipMoment(id: "days.\(threshold)",
                          message: String(localized: "지금까지 \(count)일 동안 주접을 받았어요",
                                          comment: "Tip ask card: on how many days the person has received their daily compliment"))
        }
    }
}

/// 설정 '요금제와 응원' 묶음에 서는 응원하기 줄. 시트로 연다.
/// 판매 중인 팁이 있어야 선다.
struct JujobTipJarRow: View {
    @ObservedObject private var tipJar = JujobSpec.tipJar
    @State private var showTipJar = false
    /// 묶음의 첫 줄이면 위 구분선을 긋지 않는다.
    private let leadingDivider: Bool

    init(leadingDivider: Bool = true) {
        self.leadingDivider = leadingDivider
    }

    var body: some View {
        if tipJar.isAvailable {
            VStack(spacing: 20) {
                if leadingDivider { Divider() }
                Button {
                    showTipJar = true
                } label: {
                    SettingsRow(icon: "heart.fill", title: Text(LeeoTipText.entry))
                }
            }
            .sheet(isPresented: $showTipJar) {
                NavigationStack {
                    LeeoTipJarView<JujobSpec>(tipJar: tipJar)
                        .toolbar {
                            ToolbarItem(placement: .cancellationAction) {
                                Button { showTipJar = false } label: { Label("닫기", systemImage: "xmark") }
                            }
                        }
                }
                .supportSheetStyle()
            }
        }
    }
}

/// '개발자에게 문의' 묶음에 서는 백업 및 복원 줄. 응원하기 줄처럼 시트로 연다.
struct JujobVaultRow: View {
    @State private var showVault = false

    var body: some View {
        VStack(spacing: 20) {
            Divider()
            Button {
                showVault = true
            } label: {
                SettingsRow(icon: "externaldrive.badge.timemachine", title: Text(LeeoVaultText.entry))
            }
        }
        .sheet(isPresented: $showVault) {
            NavigationStack {
                LeeoVaultView(appName: JujobSpec.displayName)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button { showVault = false } label: { Label("닫기", systemImage: "xmark") }
                        }
                    }
            }
            .supportSheetStyle()
        }
    }
}

private extension View {
    /// 설정 화면은 글자를 앱의 글자색으로 건다. 시트는 띄운 자리의 환경을 물려받으므로, 그대로 두면
    /// LeeoKit 목록의 줄이 제 바탕과 안 맞는 글자색이 된다 — 1.0.5(5) 심사에서 흰 바탕에 흰 글자로
    /// "백업 및 복원이 불러와지지 않는다"고 리젝된 까닭이다. 물려받은 글자색과 단추 모양을 지운다.
    func supportSheetStyle() -> some View {
        foregroundStyle(.primary)
            .buttonStyle(.automatic)
    }
}
