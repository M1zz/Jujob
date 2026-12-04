//
//  LegacyMoodSelectionView.swift
//  Jujob
//
//  Created by hyunho lee on 2024/11/24.
//
//  ⚠️ 새 디자인을 모두에게 내는 배포에서 이 파일을 지운다.
//  지금 홈(새 디자인을 켜지 않았을 때)의 "기분 선택" 시트. 새 홈에서는 순간 고르기 칩이 이 일을 한다.
//

import SwiftUI

struct LegacyMoodSelectionView: View {
    @ObservedObject var manager: WidgetManager
    @Environment(\.presentationMode) var presentationMode

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationView {
            ZStack {
                Color(#colorLiteral(red: 0.1350388601, green: 0.1350388601, blue: 0.1350388601, alpha: 1))
                    .edgesIgnoringSafeArea(.all)

                ScrollView {
                    VStack(spacing: 20) {
                        HeaderSection

                        LazyVGrid(columns: columns, spacing: 15) {
                            ForEach(QuoteCategory.allCases) { category in
                                LegacyCategoryCard(
                                    category: category,
                                    isSelected: manager.currentQuoteCategory == category
                                ) {
                                    manager.currentQuoteCategory = category
                                    manager.updateCurrentQuote()
                                    presentationMode.wrappedValue.dismiss()
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.vertical, 20)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                    .accessibilityLabel(Text("닫기"))
                }
            }
        }
    }

    private var HeaderSection: some View {
        Text("오늘 기분이 어때요?")
            .font(.system(.title, weight: .bold))
            .accessibilityAddTraits(.isHeader)
            .foregroundColor(.white)
            .padding(.top, 20)
    }
}

struct LegacyCategoryCard: View {
    let category: QuoteCategory
    let isSelected: Bool
    let action: () -> Void

    private var categoryColor: Color {
        switch category {
        case .morning: return Color(#colorLiteral(red: 1, green: 0.8, blue: 0.4, alpha: 1))
        case .evening: return Color(#colorLiteral(red: 0.3, green: 0.3, blue: 0.6, alpha: 1))
        case .feelingDown: return Color(#colorLiteral(red: 0.6, green: 0.7, blue: 0.9, alpha: 1))
        case .tough: return Color(#colorLiteral(red: 0.9, green: 0.4, blue: 0.4, alpha: 1))
        case .beforeWork: return Color(#colorLiteral(red: 0.5, green: 0.6, blue: 0.8, alpha: 1))
        case .beforeExercise: return Color(#colorLiteral(red: 0.4, green: 0.8, blue: 0.4, alpha: 1))
        case .commute: return Color(#colorLiteral(red: 0.7, green: 0.7, blue: 0.7, alpha: 1))
        case .afterWork: return Color(#colorLiteral(red: 0.9, green: 0.7, blue: 0.5, alpha: 1))
        case .beforeExam: return Color(#colorLiteral(red: 0.6, green: 0.5, blue: 0.9, alpha: 1))
        case .beforeInterview: return Color(#colorLiteral(red: 0.4, green: 0.6, blue: 0.9, alpha: 1))
        case .beforeDate: return Color(#colorLiteral(red: 1, green: 0.6, blue: 0.7, alpha: 1))
        case .motivation: return Color(#colorLiteral(red: 1, green: 0.5, blue: 0.3, alpha: 1))
        case .confidence: return Color(#colorLiteral(red: 0.9, green: 0.8, blue: 0.3, alpha: 1))
        case .healing: return Color(#colorLiteral(red: 0.5, green: 0.8, blue: 0.7, alpha: 1))
        case .fandom: return Color(#colorLiteral(red: 1, green: 0.4, blue: 0.6, alpha: 1))
        case .monday: return Color(#colorLiteral(red: 0.45, green: 0.65, blue: 0.95, alpha: 1))
        case .overtime: return Color(#colorLiteral(red: 0.35, green: 0.35, blue: 0.65, alpha: 1))
        case .birthday: return Color(#colorLiteral(red: 1, green: 0.55, blue: 0.75, alpha: 1))
        case .random: return Color(#colorLiteral(red: 0.7, green: 0.5, blue: 0.9, alpha: 1))
        }
    }

    var body: some View {
        Button(action: action) {
            VStack(spacing: 12) {
                Text(category.emoji)
                    .font(.system(size: 40))
                    .accessibilityHidden(true)

                Text(category.displayName)
                    .font(.system(.callout, weight: .semibold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 120)
            .padding(.vertical, 4)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        isSelected
                        ? LinearGradient(
                            colors: [categoryColor, categoryColor.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        : LinearGradient(
                            colors: [Color(#colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1)), Color(#colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1))],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(isSelected ? Color.white : Color.clear, lineWidth: 2)
            )
            .shadow(color: isSelected ? categoryColor.opacity(0.5) : Color.clear, radius: 10, x: 0, y: 5)
        }
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

struct LegacyMoodSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        LegacyMoodSelectionView(manager: WidgetManager())
    }
}
