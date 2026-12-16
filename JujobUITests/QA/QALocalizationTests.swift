import XCTest

/// 언어별로 켜서 주요 화면을 돌며 번역 안 된 글 · 키 노출 · 죽음을 잡는다.
/// 문구가 아니라 아이콘 식별자 · 자리로 화면을 찾는다.
final class QALocalizationTests: XCTestCase {
    override func setUp() { continueAfterFailure = true }

    private let hangul = try! NSRegularExpression(pattern: "[\\u3131-\\u318E\\uAC00-\\uD7A3]")
    private let keyLike = try! NSRegularExpression(pattern: "^[a-z][a-z0-9]*([._][a-z0-9]+)+$")

    private func texts(_ app: XCUIApplication) -> [String] {
        let q = app.descendants(matching: .any).matching(NSPredicate(format: "elementType IN %@", [XCUIElement.ElementType.staticText.rawValue, XCUIElement.ElementType.button.rawValue, XCUIElement.ElementType.textField.rawValue].map { NSNumber(value: $0) }))
        return q.allElementsBoundByIndex.compactMap { $0.exists ? $0.label : nil }.filter { !$0.isEmpty }
    }

    /// 사용자 콘텐츠(히스토리 · 즐겨찾기의 주접 문장, 사용자가 넣은 이름이 든 미리보기)는 앞 실행의 언어로 남을 수 있어
    /// 화면 글(제목 · 버튼 · 안내)만 본다. 콘텐츠 언어는 보고서 '모를 것'에서 따로 다룬다.
    private func uiTexts(_ app: XCUIApplication, screen: String) -> [String] {
        guard ["history", "favorites", "name"].contains(screen) else { return texts(app) }
        let bars = app.navigationBars.allElementsBoundByIndex.flatMap { [$0.identifier] + $0.staticTexts.allElementsBoundByIndex.map(\.label) }
        let btns = app.buttons.allElementsBoundByIndex.filter { $0.exists }.map(\.label)
        let hints = screen == "name" ? [app.textFields.firstMatch.placeholderValue ?? ""] : []
        return (bars + btns + hints).filter { !$0.isEmpty }
    }

    private func check(_ app: XCUIApplication, screen: String, lang: String, foreignHangul: Bool) {
        XCTAssertEqual(app.state, .runningForeground, "[\(lang)] \(screen) 에서 앱이 죽었다")
        qaShot(app, "\(lang)-\(screen)")
        var bad: [String] = []
        for t in uiTexts(app, screen: screen) {
            let r = NSRange(t.startIndex..., in: t)
            if foreignHangul && hangul.firstMatch(in: t, range: r) != nil { bad.append("한글: \(t)") }
            if keyLike.firstMatch(in: t, range: r) != nil { bad.append("키: \(t)") }
        }
        let uniq = Array(Set(bad)).sorted()
        print("QAL10N [\(lang)] \(screen): \(uniq)")
        XCTAssertTrue(uniq.isEmpty, "[\(lang)] \(screen) 번역 문제 \(uniq.count)개: \(uniq.prefix(5))")
    }

    private func gridButton(_ app: XCUIApplication, icon: String) -> XCUIElement {
        app.scrollViews.buttons.containing(.image, identifier: icon).firstMatch
    }

    private func closeSheet(_ app: XCUIApplication) {
        let x = app.navigationBars.buttons.element(boundBy: 0)
        if x.exists { x.tap() } else { app.swipeDown() }
        sleep(1)
    }

    private func walk(lang: String, locale: String, foreignHangul: Bool) {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(\(lang))", "-AppleLocale", locale]
        app.launch(); sleep(3)
        // 첫 실행이면 온보딩: 오른쪽 위 첫 버튼(건너뛰기 자리)과 화면을 본다
        if !app.collectionViews.firstMatch.exists {
            check(app, screen: "onboarding", lang: lang, foreignHangul: foreignHangul)
            let top = app.buttons.element(boundBy: 0)
            if top.exists { top.tap(); sleep(2) }
        }
        XCTAssertTrue(app.collectionViews.firstMatch.waitForExistence(timeout: 10), "[\(lang)] 첫 화면이 안 뜬다")
        check(app, screen: "home", lang: lang, foreignHangul: foreignHangul)
        // 아래 설정 목록 끝까지
        for i in 0..<4 { app.scrollViews.element(boundBy: max(app.scrollViews.count - 1, 0)).swipeUp(); if i == 1 { check(app, screen: "home-settings", lang: lang, foreignHangul: foreignHangul) } }
        check(app, screen: "home-bottom", lang: lang, foreignHangul: foreignHangul)
        app.terminate(); app.launch(); sleep(3)
        for (icon, name) in [("face.smiling", "mood"), ("star.fill", "favorites"), ("clock.fill", "history"), ("trophy.fill", "records"), ("person.circle", "name")] {
            let b = gridButton(app, icon: icon)
            XCTAssertTrue(b.waitForExistence(timeout: 5), "[\(lang)] \(name) 버튼 없음")
            b.tap(); sleep(2)
            check(app, screen: name, lang: lang, foreignHangul: foreignHangul)
            closeSheet(app)
        }
        // Pro 안내 화면(결제는 누르지 않는다)
        let pro = app.scrollViews.buttons.containing(.image, identifier: "sparkles").firstMatch
        qaScrollTo(pro, in: app)
        if pro.exists { pro.tap(); sleep(3); check(app, screen: "paywall", lang: lang, foreignHangul: foreignHangul) }
        app.terminate()
    }

    func testEnglishUS() { walk(lang: "en-US", locale: "en_US", foreignHangul: true) }
    func testKorean() { walk(lang: "ko", locale: "ko_KR", foreignHangul: false) }
}
