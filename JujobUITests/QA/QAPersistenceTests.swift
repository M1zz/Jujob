import XCTest

/// 만든 것 · 바꾼 것이 앱을 강제로 끄고 다시 켠 뒤에도 남는가 (한국어 고정)
final class QAPersistenceTests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    private func favoritesEmpty(_ app: XCUIApplication) -> Bool {
        app.staticTexts["즐겨찾기가 비어있어요"].waitForExistence(timeout: 3)
    }

    /// 즐겨찾기: 히스토리에서 별(하트)을 누르면 즐겨찾기에 들어가고, 다시 켜도 남고, 빼면 다시 켜도 빠져 있다
    func testFavoriteAddRemoveSurvivesRelaunch() {
        let app = qaLaunch()
        // 시작 상태를 비운다(앞 실행에 기대지 않는다)
        app.buttons["즐겨찾기"].firstMatch.tap(); sleep(2)
        var guardN = 0
        while !favoritesEmpty(app) && guardN < 30 {
            let filled = app.buttons.matching(identifier: "heart.fill").firstMatch
            if filled.exists { filled.tap(); sleep(1) } else { break }
            guardN += 1
        }
        qaClose(app)

        app.buttons["다음 주접"].firstMatch.tap(); sleep(1)
        let text = qaCardText(app)
        app.buttons["히스토리"].firstMatch.tap(); sleep(2)
        let heart = app.buttons.matching(identifier: "heart").firstMatch
        XCTAssertTrue(heart.waitForExistence(timeout: 3), "히스토리에 즐겨찾기 버튼이 없다")
        heart.tap(); sleep(1)
        qaShot(app, "fav-tapped")

        qaRelaunch(app)
        app.buttons["즐겨찾기"].firstMatch.tap(); sleep(2)
        qaShot(app, "fav-after-relaunch")
        qaTree(app, "fav-after-relaunch")
        let prefix = String(text.prefix(8))
        let saved = app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH %@", prefix)).firstMatch
        XCTAssertTrue(saved.waitForExistence(timeout: 3), "다시 켠 즐겨찾기에 저장한 주접이 없다: \(text)")

        // 빼기
        let filled = app.buttons.matching(identifier: "heart.fill").firstMatch
        XCTAssertTrue(filled.exists, "즐겨찾기 화면에 빼기(채워진 하트) 버튼이 없다")
        filled.tap(); sleep(1)
        qaRelaunch(app)
        app.buttons["즐겨찾기"].firstMatch.tap(); sleep(2)
        XCTAssertTrue(favoritesEmpty(app), "즐겨찾기에서 뺀 주접이 다시 켠 뒤 돌아왔다")
    }

    /// 기분: 고른 기분이 다시 켜도 남는다
    func testMoodSurvivesRelaunch() {
        let app = qaLaunch()
        app.buttons["기분 선택"].firstMatch.tap()
        app.buttons["힐링"].firstMatch.tap(); sleep(2)
        if app.navigationBars.buttons["닫기"].exists { qaClose(app) }
        qaRelaunch(app)
        qaShot(app, "mood-relaunch")
        XCTAssertTrue(app.staticTexts["힐링"].waitForExistence(timeout: 3), "다시 켠 뒤 기분이 '힐링'이 아니다")
    }

    /// 위젯 설정: 정렬 · 새로고침 주기 · 제안한 사람 스위치가 다시 켜도 남는다
    func testWidgetSettingsSurviveRelaunch() {
        let app = qaLaunch()
        let left = app.buttons["왼쪽"]; qaScrollTo(left, in: app)
        left.tap()
        let m15 = app.buttons["15분"]; qaScrollTo(m15, in: app)
        m15.tap()
        let sw = app.switches["제안한 사람"]; qaScrollTo(sw, in: app)
        let before = sw.value as? String
        sw.switches.firstMatch.exists ? sw.switches.firstMatch.tap() : sw.tap()
        sleep(1)
        let after = sw.value as? String
        XCTAssertNotEqual(before, after, "제안한 사람 스위치가 눌러도 안 바뀐다")

        qaRelaunch(app)
        qaScrollTo(app.buttons["15분"], in: app)
        qaShot(app, "settings-relaunch")
        XCTAssertTrue(app.buttons["왼쪽"].isSelected, "다시 켠 뒤 정렬이 '왼쪽'이 아니다")
        XCTAssertTrue(app.buttons["15분"].isSelected, "다시 켠 뒤 새로고침 주기가 15분이 아니다")
        XCTAssertEqual(app.switches["제안한 사람"].value as? String, after, "다시 켠 뒤 제안한 사람 스위치가 되돌아갔다")

        // 원래대로 돌려 둔다
        app.buttons["중앙"].tap(); app.buttons["5분"].tap()
        let s2 = app.switches["제안한 사람"]
        if (s2.value as? String) != before { s2.switches.firstMatch.exists ? s2.switches.firstMatch.tap() : s2.tap() }
    }
}
