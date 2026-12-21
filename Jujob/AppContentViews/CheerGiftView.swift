//
//  CheerGiftView.swift
//  Jujob · JujobClip
//
//  친구가 보낸 주접 한마디. 앱 클립의 첫 화면이고, 앱이 깔려 있으면 앱이 시트로 띄운다 (→ ClipInvite.swift).
//  받은 사람은 한 번 눌러 아무 주접 하나를 돌려준다.
//

import SwiftUI

struct CheerGiftView: View {
    let invite: ClipInvite
    /// 돌려줄 주접 — 열 때 하나 골라 둔다. 보낸 이름은 앱이면 내 이름, 앱 클립이면 없음.
    @State private var reply: ClipInvite

    init(invite: ClipInvite, replyFrom: String? = nil) {
        self.invite = invite
        _reply = State(initialValue: .random(from: replyFrom))
    }

    var body: some View {
        VStack(spacing: 20) {
            Spacer(minLength: 12)
            Group {
                if let from = invite.from {
                    Text("\(from)님이 주접을 보냈어요")
                } else {
                    Text("주접 한마디가 도착했어요")
                }
            }
            .font(.title3.weight(.bold))
            .multilineTextAlignment(.center)
            .accessibilityAddTraits(.isHeader)

            QuoteBubble(text: invite.text)
                .layoutPriority(1)

            Spacer(minLength: 12)

            ShareLink(item: reply.url, message: Text("주접 한마디 보내요")) {
                Label("주접 돌려주기", systemImage: "arrowshape.turn.up.left.fill")
            }
            .buttonStyle(JujobPrimaryButtonStyle())
            .accessibilityHint(Text("아무 주접 하나를 링크로 보내요"))
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
        .frame(maxWidth: 520)
        .frame(maxWidth: .infinity)
        .jujobScreen()
    }
}
