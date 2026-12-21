//
//  ClipInvite.swift
//  Jujob · JujobClip
//
//  친구에게 주접 보내기 — 링크 하나로 앱 없이 내가 고른 주접을 받는다.
//  링크는 Apple 이 앱 클립마다 주는 기본 주소다. 앱이 깔려 있으면 앱이, 없으면 앱 클립이 열린다.
//  링크에는 주접 번호(Quotes.xcstrings 의 quote.NNN)와 보낸 사람 이름만 담는다 — 받는 사람의 언어로 읽힌다.
//

import Foundation

struct ClipInvite: Equatable, Identifiable {
    /// 주접 번호 — `QuotesManager.quotes` 의 자리 + 1 (= quote.NNN 의 NNN). 번호는 바뀌지 않는다.
    var number: Int
    /// 보낸 사람 이름 (없으면 익명).
    var from: String?

    var id: String { url.absoluteString }

    private static let base = "https://appclip.apple.com/id?p=com.leeo.JuJob.Clip"
    private static let group = "group.com.leeo.JuJob"
    private static let handoffKey = "clipInvite"

    init(number: Int, from: String? = nil) {
        self.number = number
        self.from = Self.clean(from)
    }

    /// 화면에 뜬 주접으로 만든다. 목록에 없는 글(직접 쓴 것 등)이면 nil.
    init?(text: String, from: String? = nil) {
        guard let index = QuotesManager.quotes.firstIndex(where: { $0.text == text }) else { return nil }
        self.init(number: index + 1, from: from)
    }

    /// 아무 주접 하나 — 받은 사람이 돌려줄 때.
    static func random(from: String? = nil) -> ClipInvite {
        ClipInvite(number: Int.random(in: 1...QuotesManager.quotes.count), from: from)
    }

    init?(url: URL?) {
        guard let url, url.host == "appclip.apple.com",
              let items = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems else { return nil }
        func value(_ name: String) -> String? { items.first { $0.name == name }?.value }
        guard let text = value("q"), text.count <= 4, let number = Int(text),
              QuotesManager.quotes.indices.contains(number - 1) else { return nil }
        self.number = number
        self.from = Self.clean(value("f"))
    }

    var url: URL {
        var parts = URLComponents(string: Self.base)!
        var items = parts.queryItems ?? []
        items.append(URLQueryItem(name: "q", value: String(number)))
        if let from { items.append(URLQueryItem(name: "f", value: from)) }
        parts.queryItems = items
        return parts.url!
    }

    var text: String { QuotesManager.quotes[number - 1].text }

    /// 이름은 한 줄, 20자까지. 비면 없는 것으로.
    private static func clean(_ name: String?) -> String? {
        let line = (name ?? "").filter { !$0.isNewline && !($0.unicodeScalars.first?.properties.generalCategory == .control) }
        let trimmed = String(line.trimmingCharacters(in: .whitespaces).prefix(20))
        return trimmed.isEmpty ? nil : trimmed
    }

    // MARK: 앱 클립 → 앱

    /// 앱 클립이 담아 둔다 — 앱을 받아 처음 열면 받은 주접이 그대로 뜬다.
    func keepForApp() {
        UserDefaults(suiteName: Self.group)?.set(url.absoluteString, forKey: Self.handoffKey)
    }

    /// 앱이 한 번 꺼내 간다.
    static func takeFromClip() -> ClipInvite? {
        guard let defaults = UserDefaults(suiteName: group), let text = defaults.string(forKey: handoffKey) else { return nil }
        defaults.removeObject(forKey: handoffKey)
        return ClipInvite(url: URL(string: text))
    }
}
