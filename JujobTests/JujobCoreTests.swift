import XCTest
import LeeoKit
@testable import Jujob

/// 주접 고르기 · 이름 넣기 · 앱 계약의 단위 테스트.
final class JujobCoreTests: XCTestCase {
    /// 출시 전 자동 점검 — 계약(JujobSpec)에 내면 안 되는 구멍이 없다.
    func testSpecIsReleasable() {
        let issues = LeeoPreflight.audit(JujobSpec.self)
        XCTAssertTrue(issues.isReleasable, issues.errors.map(\.message).joined(separator: "\n"))
    }

    /// 순간마다 고를 주접이 둘 이상 있어야 "주접 한 번 더" 가 다른 한마디를 보여 준다.
    func testEveryMomentHasQuotesToPickFrom() {
        for category in QuoteCategory.allCases {
            XCTAssertGreaterThan(QuotesManager.quotes(in: category).count, 1, "\(category)")
        }
    }

    /// 위젯도 쓰는 뽑기: 고른 순간의 주접만, 바로 앞과 다른 것으로 나온다.
    func testNextQuoteStaysInThePickedMoment() {
        let manager = WidgetManager()
        let before = manager.currentQuoteCategory
        defer { manager.currentQuoteCategory = before }
        manager.currentQuoteCategory = .tough
        for _ in 0..<30 {
            let last = manager.currentQuote.text
            manager.showAnotherQuote()
            XCTAssertEqual(manager.currentQuote.category, .tough)
            XCTAssertNotEqual(manager.currentQuote.text, last)
        }
        // 위젯은 따로 뜬 관리자로 읽는다 — 앱에서 고른 순간이 그대로 이어져야 한다.
        XCTAssertEqual(WidgetManager().currentQuoteCategory, .tough)
    }

    /// 고른 적 없는 사람의 위젯이 아침 주접만 보여 주지 않는다. 직접 고른 아침은 지킨다.
    func testUnpickedMomentMeansAnything() {
        XCTAssertEqual(WidgetManager.startingCategory(stored: nil, defaultsFixed: false), .random)
        XCTAssertEqual(WidgetManager.startingCategory(stored: "아침", defaultsFixed: false), .random)
        XCTAssertEqual(WidgetManager.startingCategory(stored: "아침", defaultsFixed: true), .morning)
        XCTAssertEqual(WidgetManager.startingCategory(stored: "힘들때", defaultsFixed: false), .tough)
    }

    /// 한국어는 '당신' 자리에 이름이 들어가고, 그 낱말이 없는 문구는 그대로다.
    func testKoreanNameReplacesTheSecondPersonWord() {
        func insert(_ text: String) -> String {
            UserPreferencesManager.insertName("민지", into: text, language: "ko", token: "당신")
        }
        XCTAssertEqual(insert("당신, 최고예요"), "민지, 최고예요")
        XCTAssertEqual(insert("오늘도 좋은 하루"), "오늘도 좋은 하루")
    }

    /// 다른 언어는 이름을 앞에서 부르고 문장은 건드리지 않는다. 낱말 속 글자(yourself)는 2인칭이 아니다.
    func testOtherLanguagesCallTheNameFirst() {
        func insert(_ text: String, _ language: String, _ token: String) -> String {
            UserPreferencesManager.insertName("Mina", into: text, language: language, token: token)
        }
        XCTAssertEqual(insert("You are a hero", "en", "you"), "Mina! You are a hero")
        XCTAssertEqual(insert("Believe in yourself", "en", "you"), "Believe in yourself")
        XCTAssertEqual(insert("Tu es un héros", "fr", "tu"), "Mina ! Tu es un héros")
        XCTAssertEqual(insert("あなたは最高", "ja", "あなた"), "Mina、あなたは最高")
    }

    /// 이름에 특수 기호가 있어도 그대로 들어간다.
    func testInsertNameKeepsSpecialCharacters() {
        XCTAssertEqual(UserPreferencesManager.insertName("$1 & \\o/", into: "당신", language: "ko", token: "당신"), "$1 & \\o/")
        XCTAssertEqual(UserPreferencesManager.insertName("$1", into: "you", language: "en", token: "you"), "$1! you")
    }

    /// 주접은 641개다. 50 · 100개를 본 업적이 "모두 봤다" 고 하지 않는다.
    func testCountAchievementsDoNotClaimToBeAllQuotes() {
        let counts = Achievement.allAchievements.filter { $0.id.hasPrefix("total_") }
        XCTAssertFalse(counts.isEmpty)
        for achievement in counts {
            XCTAssertLessThan(achievement.requirement, QuotesManager.quotes.count)
            XCTAssertFalse(achievement.specialQuotes.contains { $0.contains("모두") || $0.contains("all \(achievement.requirement)") }, achievement.id)
        }
    }

    /// 스토어 이름과 같게: 영어 화면은 미국 · 영국 모두 Daily Gush 다.
    func testEnglishDisplayNameMatchesStore() throws {
        for code in ["en", "en-GB"] {
            let path = try XCTUnwrap(Bundle.main.path(forResource: code, ofType: "lproj"), code)
            let bundle = try XCTUnwrap(Bundle(path: path))
            XCTAssertEqual(bundle.localizedString(forKey: "CFBundleDisplayName", value: nil, table: "InfoPlist"), "Daily Gush", code)
            XCTAssertEqual(bundle.localizedString(forKey: "오늘의 주접 Pro", value: nil, table: nil), "Daily Gush Pro", code)
        }
    }

    /// 홈의 글자는 노을 바탕 위 · 작은 단추 바탕 위 어디서든 라이트 · 다크 모두 4.5:1 이상이다.
    func testHomeTextIsReadableOnTheSunset() {
        for style in [UIUserInterfaceStyle.light, .dark] {
            let traits = UITraitCollection(userInterfaceStyle: style)
            func rgba(_ name: String) -> [CGFloat] {
                var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
                UIColor(named: name, in: .main, compatibleWith: traits)!
                    .resolvedColor(with: traits).getRed(&r, green: &g, blue: &b, alpha: &a)
                return [r, g, b, a]
            }
            func luminance(_ c: [CGFloat]) -> CGFloat {
                let l = c.prefix(3).map { $0 <= 0.03928 ? $0 / 12.92 : pow(($0 + 0.055) / 1.055, 2.4) }
                return 0.2126 * l[0] + 0.7152 * l[1] + 0.0722 * l[2]
            }
            func over(_ top: [CGFloat], _ bottom: [CGFloat]) -> [CGFloat] {
                (0..<3).map { top[$0] * top[3] + bottom[$0] * (1 - top[3]) } + [1]
            }
            for sunset in ["SunsetTop", "SunsetBottom"] {
                for ground in [rgba(sunset), over(rgba("Chip"), rgba(sunset))] {
                    let text = luminance(over(rgba("Ink"), ground)), back = luminance(ground)
                    XCTAssertGreaterThanOrEqual((max(text, back) + 0.05) / (min(text, back) + 0.05), 4.5,
                                                "\(sunset) \(style == .dark ? "다크" : "라이트")")
                }
            }
        }
    }
}

// MARK: - 친구에게 주접 보내기 (앱 클립 링크)

final class ClipInviteTests: XCTestCase {
    /// 고른 주접과 보낸 이름이 링크를 거쳐 그대로 돌아온다.
    func testInviteLinkCarriesTheQuoteAndName() throws {
        let quote = QuotesManager.quotes[41]
        let invite = try XCTUnwrap(ClipInvite(text: quote.text, from: "민지"))
        XCTAssertEqual(invite.url.host, "appclip.apple.com")
        XCTAssertTrue(invite.url.absoluteString.contains("p=com.leeo.JuJob.Clip"))
        let received = try XCTUnwrap(ClipInvite(url: invite.url))
        XCTAssertEqual(received, invite)
        XCTAssertEqual(received.text, quote.text)
        XCTAssertEqual(received.from, "민지")
        XCTAssertEqual(ClipInvite(url: ClipInvite(number: 7).url)?.from, nil)
    }

    /// 남의 주소 · 없는 번호 · 숫자 아닌 값은 버리고, 이름은 한 줄 20자로 줄인다.
    func testInviteRejectsOddLinks() {
        let base = "https://appclip.apple.com/id?p=com.leeo.JuJob.Clip"
        XCTAssertNil(ClipInvite(url: URL(string: "https://example.com/id?q=3")))
        XCTAssertNil(ClipInvite(url: URL(string: base)))
        XCTAssertNil(ClipInvite(url: URL(string: base + "&q=0")))
        XCTAssertNil(ClipInvite(url: URL(string: base + "&q=\(QuotesManager.quotes.count + 1)")))
        XCTAssertNil(ClipInvite(url: URL(string: base + "&q=abc")))
        XCTAssertNil(ClipInvite(url: URL(string: base + "&q=00001")))
        let long = ClipInvite(url: URL(string: base + "&q=3&f=" + String(repeating: "가", count: 50) + "%0A"))
        XCTAssertEqual(long?.from?.count, 20)
        XCTAssertNil(ClipInvite(url: URL(string: base + "&q=3&f=%20%20"))?.from)
    }

    /// 직접 쓴 글처럼 목록에 없는 주접은 링크를 만들지 않는다 (공유 단추만 남는다).
    func testUnknownTextMakesNoInvite() {
        XCTAssertNil(ClipInvite(text: "목록에 없는 글"))
    }
}
