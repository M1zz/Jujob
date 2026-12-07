//
//  TutorialContentView.swift
//  Quotes
//
//  Created by Apps4World on 10/10/20.
//

import SwiftUI

/// Steps for the tutorial screen
enum TutorialStep: String, CaseIterable, Identifiable {
    case stepOne = "1"
    case stepTwo = "2"
    case stepThree = "3"
    
    var id: Int { hashValue }
    
    var description: String {
        switch self {
        case .stepOne:
            return String(localized: "홈 화면을 길게 눌러 지글 모드로 진입한 후 우측/좌측 상단의 ➕를 탭합니다.")
        case .stepTwo:
            return String(localized: "앱 이름이 나올 때 까지 스크롤 해주세요.\n\"오늘의 주접\"")
        case .stepThree:
            return String(localized: "이제 위젯 크기를 선택하고 \"위젯 추가\" 버튼을 누르기만 하면 됩니다.")
        }
    }
}

/// This is the `how to` screen. 설정에서 밀어 넣어 연다.
struct TutorialContentView: View {
    var body: some View {
        ScrollView {
            TutorialSteps()
                .padding(.top)
        }
        .jujobScreen()
        .navigationTitle(Text("Tutorial"))
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// 위젯을 홈 화면에 더하는 세 단계. 튜토리얼 화면과 첫 실행 안내(`OnboardingView`)가 함께 쓴다.
struct TutorialSteps: View {
    var body: some View {
        VStack(spacing: 0) {
            ForEach(TutorialStep.allCases) { step in
                TutorialStepView(step: step)
            }
        }
    }
    
    private func TutorialStepView(step: TutorialStep) -> some View {
        VStack {
            Text(step.rawValue)
                .font(.system(.title2)).bold()
                .padding()
                .foregroundStyle(JujobTheme.plum)
                .background(Circle().foregroundStyle(JujobTheme.bubble))
            Text(step.description)
                .font(.system(.title3))
                .padding(24)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .jujobCard(cornerRadius: 20)
        }
        .accessibilityElement(children: .combine)
        .padding([.leading, .trailing, .bottom], 22)
    }
}

// MARK: - Render preview UI
struct TutorialContentView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack { TutorialContentView() }
    }
}

/// Get the app name
extension Bundle {
    var displayName: String? {
        return object(forInfoDictionaryKey: "CFBundleDisplayName") as? String
    }
}

