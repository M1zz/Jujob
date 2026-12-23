//
//  OnboardingView.swift
//  Jujob
//
//  처음 연 사람에게 세 장으로 보여 준다.
//  1. 인사와 함께 오늘의 주접을 직접 받아 본다 — 카드를 누르면 앱의 '다음 주접'과 같은 코드로 새 주접이 나온다.
//     받은 주접이 그대로 위젯에 걸리고 기록 · 연속 기록의 첫날이 된다.
//  2. 앱 밖에서 주접을 만나는 곳 — 홈 화면 위젯 · Siri · 검색.
//  3. 위젯 두는 법 세 단계. → 시작하기.
//  새로 설치한 사람에게만 뜬다. 쓰던 사람은 켤 때 본 것으로 표시한다(`markSeenForExistingUsers`).
//  ⚠️ 끝내면 onboarding_completed, 건너뛰면 onboarding_skipped — 허브 품질 탭의 온보딩이 이 둘을 센다.
//

import SwiftUI
import WidgetKit
import LeeoKit

struct OnboardingView: View {
    /// 본 적이 있는가 (`UserDefaults.standard`).
    static let seenKey = "hasSeenOnboarding"

    @ObservedObject var manager: WidgetManager
    /// 끝났을 때 (끝까지 갔든 건너뛰었든).
    var onFinish: () -> Void

    @State private var page = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// 카드를 한 번이라도 눌러 봤는가 (그 전까지 손가락이 누를 곳을 알려 준다)
    @State private var hasDrawn = false
    @State private var pulse = false

    private let pageCount = 3
    private let background = Color(#colorLiteral(red: 0.1350388601, green: 0.1350388601, blue: 0.1350388601, alpha: 1))

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Spacer()
                if page < pageCount - 1 {
                    Button("건너뛰기") { finish(skipped: true) }
                        .foregroundColor(.gray)
                }
            }
            .frame(minHeight: 44)
            .padding(.horizontal)

            ScrollView {
                Group {
                    switch page {
                    case 0: cheerStep
                    case 1: placesStep
                    default: widgetStep
                    }
                }
                .frame(maxWidth: 520)
                .frame(maxWidth: .infinity)
                .padding(.top, 12)
            }
            .id(page)
            .transition(reduceMotion ? .opacity : .asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                                              removal: .move(edge: .leading).combined(with: .opacity)))

            footer
        }
        .foregroundColor(.white)
        .background(background.ignoresSafeArea())
        .preferredColorScheme(.dark)
        .onAppear {
            // 처음이면 오늘의 주접 하나를 받아 둔다 — 첫 기록이자 위젯에 걸릴 주접.
            if UserPreferencesManager.shared.quoteHistory.isEmpty { manager.showAnotherQuote() }
        }
    }

    // MARK: 1. 오늘의 주접 받기

    private var cheerStep: some View {
        VStack(spacing: 24) {
            header(title: "반가워요! 오늘의 주접이 왔어요",
                   message: "주접은 나를 기분 좋게 띄워 주는 한마디예요. 카드를 눌러 다른 주접도 받아 보세요.")

            Button(action: drawNext) {
                WidgetView(entry: QuoteEntry(date: Date(), quote: nil), manager: manager, isPreview: true)
                    .aspectRatio(2.1, contentMode: .fit)
                    .cornerRadius(30)
                    .shadow(radius: 10)
                    .id(manager.currentQuote.text)
                    .transition(reduceMotion ? .opacity : .scale(scale: 0.92).combined(with: .opacity))
                    .overlay(alignment: .bottomTrailing) {
                        if !hasDrawn {
                            Image(systemName: "hand.tap.fill")
                                .font(.system(size: 24, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(10)
                                .background(Circle().fill(Color.blue))
                                .scaleEffect(pulse ? 1.15 : 0.95)
                                .offset(x: 6, y: 10)
                                .transition(.opacity)
                                .accessibilityHidden(true)
                        }
                    }
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 24)
            .accessibilityLabel(Text(verbatim: manager.currentQuote.text))
            .accessibilityHint(Text("카드를 누르면 다른 주접이 나와요"))

            Button(action: drawNext) {
                Label(String(localized: "다음 주접"), systemImage: "arrow.clockwise")
                    .font(.system(.callout, weight: .semibold))
            }
            .foregroundColor(.cyan)
        }
        .padding(.horizontal)
        .onAppear {
            guard !reduceMotion else { return }
            withAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) { pulse = true }
        }
    }

    // MARK: 2. 주접을 만나는 곳

    private var placesStep: some View {
        VStack(spacing: 24) {
            header(title: "앱 밖에서도 주접을 만나요", message: "앱을 열지 않아도 주접이 먼저 찾아와요.")
                .padding(.horizontal)

            // 위젯(홈 화면 · 잠금화면) · Siri · 검색
            VStack(alignment: .leading, spacing: 18) {
                placeRow(icon: "square.grid.2x2.fill", title: Text("홈 화면이나 잠금화면에 두면 매일 와요"),
                         detail: Text("앱을 열지 않아도 위젯이 새 주접을 보여 줘요"))
                placeRow(icon: "mic.fill", title: Text("Siri에게 말해요"),
                         detail: Text(verbatim: "“\(Self.siriPhrase)”"))
                if #available(iOS 18.0, *) {
                    placeRow(icon: "magnifyingglass", title: Text("검색으로 찾아요"),
                             detail: Text("즐겨찾기한 주접이 검색에 나와요"))
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 20).fill(Color.white.opacity(0.08)))
            .padding(.horizontal, 22)
        }
    }

    // MARK: 3. 위젯 두는 법

    private var widgetStep: some View {
        VStack(spacing: 24) {
            header(title: "위젯 두는 법", message: "세 번만 누르면 돼요. 나중에 해도 괜찮아요.")
                .padding(.horizontal)

            // 홈 화면에 놓였을 때의 모습
            WidgetView(entry: QuoteEntry(date: Date(), quote: nil), manager: manager, isPreview: true)
                .aspectRatio(2.1, contentMode: .fit)
                .cornerRadius(26)
                .shadow(radius: 8)
                .padding(.horizontal, 40)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 16) {
                howToRow(1, Text("홈 화면의 빈 곳을 꾹 눌러요"))
                howToRow(2, Text("위쪽 모서리의 ‘편집’이나 ‘+’를 눌러 위젯 추가로 가요"))
                howToRow(3, Text("‘\(Self.appName)’을 찾아 마음에 드는 크기로 추가해요"))
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 20).fill(Color.white.opacity(0.08)))
            .padding(.horizontal, 22)
        }
    }

    private func howToRow(_ number: Int, _ text: Text) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 14) {
            Text(verbatim: "\(number)")
                .font(.system(.subheadline, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 28, height: 28)
                .background(Circle().fill(Color.blue))
                .accessibilityHidden(true)
            text
                .font(.body)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }

    private func placeRow(icon: String, title: Text, detail: Text) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.cyan)
                .frame(width: 40, height: 40)
                .background(Circle().fill(Color.cyan.opacity(0.15)))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                title
                    .font(.headline)
                detail
                    .font(.callout)
                    .foregroundColor(.gray)
            }
            .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }

    /// Siri 가 알아듣는 말 그대로 (→ JujobShortcuts, `AppShortcuts.xcstrings`). 앱 이름은 그 언어의 홈 화면 이름.
    private static var siriPhrase: String {
        Bundle.main.localizedString(forKey: "${applicationName} one line", value: nil, table: "AppShortcuts")
            .replacingOccurrences(of: "${applicationName}", with: appName)
    }

    /// 그 언어의 홈 화면 이름
    private static var appName: String {
        Bundle.main.localizedInfoDictionary?["CFBundleDisplayName"] as? String
            ?? Bundle.main.displayName ?? JujobSpec.displayName
    }

    private func header(title: LocalizedStringKey, message: LocalizedStringKey) -> some View {
        VStack(spacing: 10) {
            Text(title)
                .font(.title2.bold())
                .accessibilityAddTraits(.isHeader)
            Text(message)
                .font(.callout)
                .foregroundColor(.gray)
        }
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: 아래 단추

    private var footer: some View {
        VStack(spacing: 18) {
            HStack(spacing: 8) {
                ForEach(0..<pageCount, id: \.self) { index in
                    Capsule()
                        .fill(index == page ? Color.white : Color.white.opacity(0.3))
                        .frame(width: index == page ? 22 : 8, height: 8)
                }
            }
            .accessibilityHidden(true)

            Button {
                if page < pageCount - 1 {
                    withAnimation(reduceMotion ? nil : .spring(duration: 0.5)) { page += 1 }
                } else {
                    finish(skipped: false)
                }
            } label: {
                (page < pageCount - 1 ? Text("다음") : Text("시작하기"))
                    .font(.system(.title3, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 12).fill(Color.blue))
            }
        }
        .frame(maxWidth: 520)
        .padding(.horizontal, 24)
        .padding(.top, 12)
        .padding(.bottom, 24)
    }

    // MARK: -

    private func drawNext() {
        hasDrawn = true
        withAnimation(reduceMotion ? nil : .spring(duration: 0.4)) { manager.showAnotherQuote() }
    }

    private func finish(skipped: Bool) {
        LeeoAnalyticsCenter.track(.custom(name: skipped ? "onboarding_skipped" : "onboarding_completed", parameters: [:]))
        // 받은 주접이 위젯에 바로 걸리게.
        WidgetCenter.shared.reloadAllTimelines()
        onFinish()
    }
}

// MARK: - 언제 띄우는가

extension OnboardingView {
    /// 스토어 스크린샷 · 데모(`-JujobDemo`) · 테스트로 띄운 실행 — 안내 없이 본 화면으로 간다(본 것으로 적지는 않는다).
    static var isStagedLaunch: Bool {
        UserDefaults.standard.string(forKey: "JujobDemo") != nil
            || ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil
    }

    /// 쓰던 사람(받은 주접 · 이름 · 즐겨찾기 · 앱이 적어 둔 Pro 상태가 있으면)은 안내를 본 것으로 적는다.
    /// 백업 금고가 되살린 뒤, 위젯 설정을 읽기(`WidgetManager`) 전에 부른다.
    static func markSeenForExistingUsers() {
        let defaults = UserDefaults.standard
        #if DEBUG
        // `-ForceOnboarding`: 쓰던 사람이어도 안내를 띄운다. 출시 빌드에는 없다.
        if ProcessInfo.processInfo.arguments.contains("-ForceOnboarding") {
            defaults.set(false, forKey: seenKey)
            return
        }
        #endif
        guard defaults.object(forKey: seenKey) == nil,
              let shared = UserDefaults(suiteName: AppConfig.appGroupId) else { return }
        let usedKeys = ["quoteHistory", "userName", "favoriteQuotes", WidgetManager.styleOpenKey]
        if usedKeys.contains(where: { shared.object(forKey: $0) != nil }) {
            defaults.set(true, forKey: seenKey)
        }
    }
}
