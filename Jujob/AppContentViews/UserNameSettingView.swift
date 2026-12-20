//
//  UserNameSettingView.swift
//  Jujob
//
//  Created by hyunho lee on 2024/11/24.
//

import SwiftUI

struct UserNameSettingView: View {
    @ObservedObject var preferencesManager = UserPreferencesManager.shared
    @Environment(\.dismiss) private var dismiss
    @State private var tempName: String = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                HeaderSection

                InputSection

                PreviewSection
            }
            .padding()
        }
        .scrollDismissesKeyboard(.interactively)
        .safeAreaInset(edge: .bottom) {
            SaveButton.padding()
        }
        .jujobScreen()
        .navigationTitle("이름 설정")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            tempName = preferencesManager.userName
        }
    }

    private var HeaderSection: some View {
        Text("주접에서 '당신' 대신\n이름을 넣어드릴게요!")
            .font(.system(.callout))
            .multilineTextAlignment(.center)
    }

    private var InputSection: some View {
        TextField("이름을 입력하세요", text: $tempName)
            .accessibilityLabel(Text("이름"))
            // 키보드의 완료로 바로 저장한다
            .submitLabel(.done)
            .onSubmit(save)
            .font(.system(.title3))
            .padding()
            .jujobCard(cornerRadius: 12)
    }

    private var PreviewSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("미리보기")
                .font(.system(.callout, weight: .semibold))
                .accessibilityAddTraits(.isHeader)

            VStack(spacing: 15) {
                PreviewQuote(
                    original: String(localized: "당신은 충분히\n가치 있는 사람이에요!"),
                    customized: preferencesManager.customizeQuote(String(localized: "당신은 충분히\n가치 있는 사람이에요!")),
                    tempName: tempName
                )

                PreviewQuote(
                    original: String(localized: "오늘도 당신답게,\n그게 최고예요!"),
                    customized: preferencesManager.customizeQuote(String(localized: "오늘도 당신답게,\n그게 최고예요!")),
                    tempName: tempName
                )
            }
        }
    }

    private func save() {
        preferencesManager.saveUserName(tempName)
        dismiss()
    }

    private var SaveButton: some View {
        Button(action: save) {
            Text("저장하기")
        }
        .buttonStyle(JujobPrimaryButtonStyle())
    }
}

struct PreviewQuote: View {
    let original: String
    let customized: String
    let tempName: String

    private var displayText: String {
        if tempName.isEmpty {
            return original
        } else {
            return UserPreferencesManager.insertName(tempName, into: original)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(displayText)
                .font(.system(.callout, design: .rounded, weight: .bold))
                .foregroundStyle(JujobTheme.plum)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .background(JujobTheme.bubble, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

struct UserNameSettingView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack { UserNameSettingView() }
    }
}
