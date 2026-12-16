import XCTest

/// 스토어 설명이 약속한 일을 첫 화면부터 끝까지 따라간다. (한국어 고정)
final class QACoreFeatureTests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    /// 다음 주접: 버튼을 누르면 카드의 문장이 바뀐다
    func testNextHypeChangesCard() {
        let app = qaLaunch()
        var seen = Set([qaCardText(app)])
        for _ in 0..<3 {
            app.buttons["다음 주접"].firstMatch.tap(); sleep(1)
            seen.insert(qaCardText(app))
        }
        qaShot(app, "next")
        XCTAssertGreaterThan(seen.count, 1, "다음 주접을 3번 눌렀는데 카드 문장이 그대로다")
    }

    /// 기분 선택: 고른 기분이 첫 화면에 표시되고 히스토리에 그 기분의 주접이 쌓인다
    func testMoodSelectionApplies() {
        let app = qaLaunch()
        app.buttons["기분 선택"].firstMatch.tap()
        let interview = app.buttons["면접전"].firstMatch
        XCTAssertTrue(interview.waitForExistence(timeout: 5))
        interview.tap(); sleep(2)
        if app.navigationBars.buttons["닫기"].exists { qaClose(app) }
        qaShot(app, "mood-after")
        XCTAssertTrue(app.staticTexts["면접전"].waitForExistence(timeout: 3), "첫 화면 기분 표시가 '면접전'으로 바뀌지 않았다")
        app.buttons["히스토리"].firstMatch.tap(); sleep(2)
        qaTree(app, "history-after-mood")
        XCTAssertTrue(app.staticTexts["면접전"].firstMatch.exists, "히스토리에 면접전 주접이 없다")
    }

    /// 이름 넣기: 이름을 저장하면 미리보기와 주접 속 '당신' 자리에 이름이 나온다
    func testNameInsertion() {
        let app = qaLaunch()
        let name = "큐에이"
        app.buttons["이름 설정"].firstMatch.tap()
        let field = app.textFields["이름"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        if let v = field.value as? String, !v.isEmpty, v != "이름을 입력하세요" {
            field.typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: v.count))
        }
        field.typeText(name)
        let preview = app.staticTexts.matching(NSPredicate(format: "label CONTAINS %@", name)).firstMatch
        XCTAssertTrue(preview.waitForExistence(timeout: 3), "미리보기에 이름이 들어가지 않았다")
        app.buttons["저장하기"].tap(); sleep(2)
        if app.navigationBars["이름 설정"].exists { qaClose(app) }
        // 다시 켜도 이름이 남아 있다
        qaRelaunch(app)
        app.buttons["이름 설정"].firstMatch.tap()
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        qaShot(app, "name-after-relaunch")
        XCTAssertEqual(field.value as? String, name, "다시 켠 뒤 이름 칸이 비었다")
        // 주접 속에 이름이 나오는지: 다음 주접을 몇 번 넘겨 '당신' 대신 이름이 보이는지
        qaClose(app)
        // 저장 뒤 새로 받은 주접들에서 '당신' 자리에 이름이 나오는지 본다
        var withName = 0, withYou: [String] = []
        for _ in 0..<12 {
            app.buttons["다음 주접"].firstMatch.tap(); sleep(1)
            let t = qaCardText(app)
            if t.contains(name) { withName += 1 }
            if t.contains("당신") { withYou.append(t) }
        }
        print("QANAME withName=\(withName) withYou=\(withYou)")
        XCTAssertTrue(withYou.isEmpty, "이름을 넣었는데 카드에 '당신'이 그대로 나온 주접 \(withYou.count)개: \(withYou.first ?? "")")
        let found = withName > 0
        qaShot(app, "name-card")
        XCTAssertTrue(found, "15번 넘기는 동안 카드에 이름이 한 번도 안 나왔다")
    }

    /// 히스토리: 본 주접이 기록으로 남는다
    func testHistoryRecordsSeen() {
        let app = qaLaunch()
        app.buttons["다음 주접"].firstMatch.tap(); sleep(1)
        let current = qaCardText(app)
        app.buttons["히스토리"].firstMatch.tap(); sleep(2)
        let first = String(current.prefix(8))
        let hit = app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH %@", first)).firstMatch
        qaTree(app, "history")
        XCTAssertTrue(hit.exists, "방금 본 주접이 히스토리에 없다: \(current)")
    }

    /// 연속 기록: 나의 기록에 오늘이 1일 이상으로 잡힌다
    func testStreakShown() {
        let app = qaLaunch()
        app.buttons["나의 기록"].firstMatch.tap()
        let streak = app.staticTexts.matching(NSPredicate(format: "label MATCHES %@", "^[0-9]+일째$")).firstMatch
        XCTAssertTrue(streak.waitForExistence(timeout: 5), "연속 기록 일수가 안 보인다")
        XCTAssertTrue(app.staticTexts["일주일 달성!"].exists)
    }
}
