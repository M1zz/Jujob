//
//  AchievementsView.swift
//  Jujob
//
//  Created by hyunho lee on 2024/11/24.
//
//  나의 기록: 큰 숫자 하나("12일째")와 한 줄(최고 · 모두), 업적은 노란 스티커.
//  받은 스티커를 누르면 그 업적으로 열린 특별 주접을 아래에서 읽는다.
//

import SwiftUI
import LeeoKit

struct AchievementsView: View {
    @ObservedObject var preferencesManager = UserPreferencesManager.shared
    @ObservedObject private var pro = JujobPro.shared
    @Environment(\.dynamicTypeSize) private var typeSize
    /// 7일 연속 카드를 닫았는가. 한 번 닫으면 다시 서지 않는다.
    @AppStorage("pro.streakCard.dismissed") private var streakCardDismissed = false
    /// 특별 주접을 읽을 스티커. 고르지 않았으면 가장 최근에 받은 것.
    @State private var selectedID: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // 컷의 호흡: 큰 숫자 → 스티커 → 특별 주접 순서로 드러난다 (LeeoCamera).
                    StreakSection.leeoStagger(0)
                    if pro.hasPro {
                        // 주접을 받은 날이 쌓였을 때만, 드물게 응원을 부탁한다 (모달 아님). 이미 Pro 를 가진 사람에게만.
                        LeeoTipAskSlot<JujobSpec>(tipJar: JujobSpec.tipJar,
                                                  reached: JujobTipMoments.reached(daysViewed: preferencesManager.dailyStreak.totalDaysViewed))
                    } else if showsStreakProCard {
                        StreakProCard
                    }
                    StickerSection.leeoStagger(1)
                    if let selected {
                        SpecialQuotesCard(achievement: selected).leeoStagger(2)
                    }
                }
                .padding(20)
            }
            .jujobScreen()
            .navigationTitle("나의 기록")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { CloseToolbarButton() }
        }
    }

    /// 지금 특별 주접을 보이는 업적: 고른 것, 없으면 가장 최근에 받은 것.
    private var selected: Achievement? {
        let unlocked = preferencesManager.achievements.filter(\.isUnlocked)
        return unlocked.first { $0.id == selectedID }
            ?? unlocked.max { ($0.unlockedDate ?? .distantPast) < ($1.unlockedDate ?? .distantPast) }
    }

    /// 7일 연속 기록 업적이 **오늘** 열렸고, 꾸밈이 잠겨 있으면 작은 카드 하나.
    private var showsStreakProCard: Bool {
        guard !pro.isOpen, !streakCardDismissed,
              let unlocked = preferencesManager.achievements.first(where: { $0.id == "streak_7" })?.unlockedDate else { return false }
        return Calendar.current.isDateInToday(unlocked)
    }

    /// 매일 챙겨 보는 습관이 된 날 — 오래 둘 위젯이니 한 번에 꾸며 두자는 작은 카드. 누르면 평생이 먼저 고른 페이월.
    private var StreakProCard: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 8) {
                Text("7일 연속으로 주접을 받았어요")
                    .font(.body.weight(.semibold))
                Text("오래 둘 위젯이니 내 홈 화면에 어울리게 꾸며 보세요.")
                    .font(.body)
                    .foregroundStyle(JujobTheme.cardSub)
                    .fixedSize(horizontal: false, vertical: true)
                Button {
                    streakCardDismissed = true
                    pro.present(.streak)
                } label: {
                    Text("오늘의 주접 Pro 보기").font(.body.weight(.semibold)).underline()
                        .frame(minHeight: 44)
                        .contentShape(Rectangle())
                }
            }
            Spacer(minLength: 0)
            Button {
                streakCardDismissed = true
            } label: {
                Image(systemName: "xmark")
                    .font(.body)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel(Text("닫기"))
        }
        .buttonStyle(.plain)
        .padding()
        .jujobCard()
    }

    /// 큰 숫자 하나와 한 줄.
    private var StreakSection: some View {
        let streak = preferencesManager.dailyStreak
        return VStack(spacing: 6) {
            Text("\(streak.currentStreak)일째")
                .font(.system(size: 60, weight: .black, design: .rounded))
                .minimumScaleFactor(0.5)
                .lineLimit(1)
            Text("최고 \(streak.longestStreak)일 · 모두 \(streak.totalDaysViewed)일")
                .font(.body.weight(.semibold))
                .foregroundStyle(JujobTheme.inkSub)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 8)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
    }

    private var StickerSection: some View {
        // 큰 글씨에서는 한 줄에 스티커를 덜 놓는다.
        let minimum: CGFloat = typeSize.isAccessibilitySize ? 150 : 100
        return VStack(alignment: .leading, spacing: 10) {
            Text("업적")
                .font(.callout.weight(.bold))
                .accessibilityAddTraits(.isHeader)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: minimum), spacing: 10, alignment: .top)], spacing: 10) {
                ForEach(preferencesManager.achievements) { achievement in
                    if achievement.isUnlocked {
                        Button { selectedID = achievement.id } label: {
                            AchievementSticker(achievement: achievement, daysLeft: 0,
                                               isSelected: achievement.id == selected?.id)
                        }
                        .buttonStyle(.plain)
                        .accessibilityAddTraits(achievement.id == selected?.id ? .isSelected : [])
                    } else {
                        AchievementSticker(achievement: achievement, daysLeft: daysLeft(achievement), isSelected: false)
                    }
                }
            }
        }
    }

    /// 이 업적까지 남은 날. 연속 업적은 지금 연속 기록에서, 누적 업적은 모두 본 날에서 센다.
    private func daysLeft(_ achievement: Achievement) -> Int {
        let streak = preferencesManager.dailyStreak
        let done = achievement.id.starts(with: "streak_") ? streak.currentStreak : streak.totalDaysViewed
        return max(achievement.requirement - done, 1)
    }
}

/// 업적 스티커. 받은 것은 노랑 + 받은 날, 아직인 것은 흐린 칸 + 자물쇠 + 남은 날. 기울이지 않는다.
struct AchievementSticker: View {
    let achievement: Achievement
    let daysLeft: Int
    let isSelected: Bool

    private var formattedDate: String {
        guard let date = achievement.unlockedDate else { return "" }
        let formatter = DateFormatter()
        formatter.setLocalizedDateFormatFromTemplate("MMMd")
        return formatter.string(from: date)
    }

    var body: some View {
        let unlocked = achievement.isUnlocked
        VStack(spacing: 6) {
            Image(systemName: unlocked ? "trophy.fill" : "lock.fill")
                .font(.title2)
                .accessibilityHidden(true)
            Text(achievement.title)
                .font(.footnote.weight(.bold))
            Group {
                if unlocked {
                    Text(verbatim: formattedDate)
                } else {
                    Text("\(daysLeft)일 남음")
                }
            }
            .font(.caption)
        }
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
        .foregroundStyle(unlocked ? JujobTheme.plum : JujobTheme.ink)
        .frame(maxWidth: .infinity, minHeight: 96)
        .padding(.horizontal, 6)
        .padding(.vertical, 10)
        .background(unlocked ? JujobTheme.bubble : JujobTheme.chip, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay {
            if isSelected {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .strokeBorder(JujobTheme.ink, lineWidth: 3)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityHint(Text(achievement.description))
    }
}

/// 받은 업적으로 열린 특별 주접.
struct SpecialQuotesCard: View {
    let achievement: Achievement
    @ObservedObject private var preferences = UserPreferencesManager.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            (Text("특별 주접") + Text(verbatim: " · ") + Text(achievement.title))
                .font(.footnote.weight(.heavy))
                .foregroundStyle(JujobTheme.cardSub)
                .accessibilityAddTraits(.isHeader)
            ForEach(achievement.specialQuotes, id: \.self) { quote in
                Text(preferences.customizeQuote(quote))
                    .font(.system(.title3, design: .rounded, weight: .bold))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .jujobCard()
    }
}

struct AchievementsView_Previews: PreviewProvider {
    static var previews: some View {
        AchievementsView()
    }
}
