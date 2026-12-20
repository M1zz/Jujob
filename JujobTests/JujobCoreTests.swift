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

    /// 이름을 넣으면 '당신' 자리에 이름이 들어가고, 다른 낱말 속 글자는 건드리지 않는다.
    func testInsertNameReplacesOnlyTheSecondPersonWord() {
        let token = UserPreferencesManager.nameToken
        let text = "\(token), 최고예요"
        XCTAssertEqual(UserPreferencesManager.insertName("민지", into: text), "민지, 최고예요")
        XCTAssertEqual(UserPreferencesManager.insertName("민지", into: "오늘도 좋은 하루"), "오늘도 좋은 하루")
    }

    /// 이름에 정규식 기호가 있어도 그대로 들어간다.
    func testInsertNameKeepsSpecialCharacters() {
        let token = UserPreferencesManager.nameToken
        XCTAssertEqual(UserPreferencesManager.insertName("$1 & \\o/", into: token), "$1 & \\o/")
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
