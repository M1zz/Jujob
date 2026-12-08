//
//  SettingsView.swift
//  Jujob
//
//  설정: 이름 설정, 위젯 올리는 방법, 앞으로 만들 기능, Siri와 단축어, 개발자에게 문의(피드백 보내기 · 응원하기 · 백업 및 복원 포함).
//

import SwiftUI
import LeeoKit

struct SettingsView: View {
    @ObservedObject private var preferences = UserPreferencesManager.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {
                    VStack(spacing: 18) {
                        NavigationLink {
                            UserNameSettingView()
                        } label: {
                            SettingsRow(icon: "person.circle", title: Text("이름 설정"), value: preferences.userName)
                        }
                        Divider()
                        NavigationLink {
                            TutorialContentView()
                        } label: {
                            SettingsRow(icon: "info.circle", title: Text("Tutorial"))
                        }
                        Divider()
                        // 앞으로 만들 기능 — 새 디자인을 먼저 켜 보는 스위치가 여기 있다 (LeeoKit)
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
                            Divider()
                            Link(destination: URL(string: "mailto:leeo@kakao.com")!) {
                                SettingsRow(icon: "envelope", title: Text("이메일로 문의하기"))
                            }
                            Divider()
                            Link(destination: URL(string: "https://instagram.com/lee25_ios")!) {
                                SettingsRow(icon: "paperplane", title: Text("인스타그램 DM (@lee25_ios)"))
                            }
                            // 개발자 응원하기 — 판매 중인 팁이 있어야 선다
                            JujobTipJarRow()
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
