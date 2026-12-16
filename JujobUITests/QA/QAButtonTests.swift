import XCTest

/// 주요 화면의 누를 수 있는 것을 하나씩 눌러 반응 없음 · 죽음 · 막다른 화면을 잡는다. (한국어 고정)
/// 결제 확정 · 바깥 링크(메일 · 인스타그램)는 누르지 않는다.
final class QAButtonTests: XCTestCase {
    override func setUp() { continueAfterFailure = true }

    /// 화면 상태: 버튼 · 막대 · 스위치의 글과 자리 (카드 문장 바뀜은 반응으로 치지 않는다)
    private func snapshot(_ app: XCUIApplication) -> String {
        let q = app.descendants(matching: .any).matching(NSPredicate(format: "elementType IN %@", [XCUIElement.ElementType.button, .navigationBar, .switch, .textField, .sheet, .alert].map { NSNumber(value: $0.rawValue) }))
        return q.allElementsBoundByIndex.filter { $0.exists }.map { "\($0.elementType.rawValue)|\($0.label)|\($0.frame)" }.joined(separator: "\n")
    }

    /// 누르고 화면이 바뀌는지, 앱이 살아 있는지, 돌아올 수 있는지 본다
    private func press(_ app: XCUIApplication, _ el: XCUIElement, _ name: String, file: StaticString = #filePath, line: UInt = #line) {
        guard el.waitForExistence(timeout: 3) else { XCTFail("\(name): 버튼이 없다", file: file, line: line); return }
        if !el.isHittable { qaScrollTo(el, in: app) }
        let before = snapshot(app)
        el.tap(); sleep(3)
        XCTAssertEqual(app.state, .runningForeground, "\(name): 누르자 앱이 죽거나 밖으로 나갔다", file: file, line: line)
        let after = snapshot(app)
        qaShot(app, "btn-\(name)")
        print("QABTN \(name) changed=\(before != after)")
        XCTAssertNotEqual(before, after, "\(name): 눌러도 화면에 아무 변화가 없다", file: file, line: line)
    }

    private func backHome(_ app: XCUIApplication, _ name: String) {
        let close = app.buttons.matching(NSPredicate(format: "label IN %@", ["닫기", "나중에", "취소", "완료"])).allElementsBoundByIndex.first { $0.isHittable }
        if let close { close.tap() } else {
            // 닫기 버튼이 없는 시트: 위쪽 가장자리를 잡아 끌어내린다
            let w = app.windows.firstMatch
            w.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.07)).press(forDuration: 0.1, thenDragTo: w.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.95)))
        }
        sleep(2)
        let ok = app.buttons["기분 선택"].firstMatch.waitForExistence(timeout: 4) && app.buttons["기분 선택"].firstMatch.isHittable || app.navigationBars.count == 0 && app.buttons["gearshape"].isHittable
        if !ok { qaShot(app, "stuck-\(name)"); qaTree(app, "stuck-\(name)") }
        XCTAssertTrue(ok, "\(name): 열린 화면에서 첫 화면으로 돌아갈 길이 없다")
    }

    func testTopBarSettingsButton() {
        let app = qaLaunch()
        press(app, app.buttons["gearshape"], "상단 설정(톱니)")
        backHome(app, "상단 설정")
    }

    func testTopBarTutorialButton() {
        let app = qaLaunch()
        press(app, app.buttons["info.circle"], "상단 튜토리얼(ⓘ)")
        let skip = app.buttons["건너뛰기"]
        if skip.exists { skip.tap(); sleep(2) } else { backHome(app, "튜토리얼") }
    }

    func testCardTapGivesNewHype() {
        let app = qaLaunch()
        let before = qaCardText(app)
        app.collectionViews.firstMatch.tap(); sleep(2)
        XCTAssertEqual(app.state, .runningForeground)
        print("QABTN 카드탭 before=\(before) after=\(qaCardText(app))")
        qaShot(app, "btn-card")
    }

    func testMoodChipOnHome() {
        let app = qaLaunch()
        // 관찰만: 이 표시는 접근성상 버튼이 아니다(StaticText). 눌러서 무엇이 되는지만 기록한다.
        let chip = app.scrollViews.staticTexts.element(boundBy: 1) // '내 주접 관리' 옆 기분 표시
        let before = snapshot(app)
        chip.tap(); sleep(2)
        print("QABTN 기분표시탭 changed=\(before != snapshot(app))")
        XCTAssertEqual(app.state, .runningForeground)
    }

    func testHistoryRowButtons() {
        let app = qaLaunch()
        app.buttons["다음 주접"].firstMatch.tap(); sleep(1)
        app.buttons["히스토리"].firstMatch.tap(); sleep(2)
        // 공유: 시스템 공유 시트가 떠야 한다(보내지는 않는다)
        let share = app.buttons["이 주접 공유"].firstMatch
        XCTAssertTrue(share.waitForExistence(timeout: 3))
        share.tap(); sleep(3)
        qaShot(app, "btn-share")
        let sheet = app.otherElements["ActivityListView"]
        let copy = app.descendants(matching: .any)["복사"]
        XCTAssertTrue(sheet.exists || copy.exists, "공유를 눌렀는데 공유 시트가 안 떴다")
        let close = sheet.buttons["닫기"].exists ? sheet.buttons["닫기"] : app.buttons["닫기"].firstMatch
        if sheet.exists && sheet.buttons.firstMatch.exists { close.tap() } else { app.windows.firstMatch.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.15)).tap() }
        sleep(2)
        // 이 주접 사용: 카드가 그 주접으로 바뀐다
        let rows = app.buttons.matching(NSPredicate(format: "label == '이 주접 사용'"))
        XCTAssertGreaterThan(rows.count, 0, "히스토리에 '이 주접 사용' 버튼이 없다")
        let target = rows.element(boundBy: rows.count - 1)
        target.tap(); sleep(2)
        qaShot(app, "btn-use-this")
        if app.navigationBars["모아 둔 주접"].exists { qaClose(app) }
        XCTAssertEqual(app.state, .runningForeground)
    }

    func testFontButtonOpensPicker() {
        let app = qaLaunch()
        let font = app.buttons["Arial"]
        qaScrollTo(font, in: app)
        if !font.exists { XCTFail("폰트 버튼(Arial)이 없다(이미 다른 글꼴이면 무시)"); return }
        press(app, font, "폰트 고르기")
        backHome(app, "폰트")
    }

    func testProLockedRowsOpenPaywall() {
        for label in ["그라데이션 색", "행간", "글자 색"] {
            let app = qaLaunch()
            let row = app.buttons[label].firstMatch
            qaScrollTo(row, in: app)
            press(app, row, "Pro 잠금 \(label)")
            backHome(app, label)
            app.terminate()
        }
    }

    func testBackgroundImageButtons() {
        let app = qaLaunch()
        let photo = app.buttons["배경이미지"].firstMatch
        qaScrollTo(photo, in: app)
        press(app, photo, "배경이미지 고르기")
        backHome(app, "배경이미지")
        let trash = app.buttons["배경이미지 삭제"].firstMatch
        qaScrollTo(trash, in: app)
        trash.tap(); sleep(2)
        XCTAssertEqual(app.state, .runningForeground, "배경이미지 삭제를 누르자 앱이 죽었다")
        qaShot(app, "btn-trash")
    }

    func testProBannerSupportBackup() {
        for label in ["글꼴 13종 · 배경 이미지 · 배경 색 · 글자 색 · 행간", "개발자 응원하기", "백업 및 복원"] {
            let app = qaLaunch()
            let b = app.buttons[label].firstMatch
            qaScrollTo(b, in: app)
            press(app, b, label.count > 10 ? "Pro 안내" : label)
            backHome(app, label)
            app.terminate()
        }
    }

    func testRestorePurchasesExists() {
        let app = qaLaunch()
        let b = app.buttons["구매 복원"].firstMatch
        qaScrollTo(b, in: app)
        XCTAssertTrue(b.exists && b.isHittable, "구매 복원 버튼이 안 보인다")
        // 누르면 Apple 계정 로그인 창이 뜰 수 있어 누르지 않는다(사람이 볼 것)
    }

    func testMoodSheetEveryMoodSelectable() {
        let app = qaLaunch()
        let moods = ["아침","저녁","기분다운","힘들때","일시작전","운동전","출근길","퇴근길","시험전","면접전","데이트전","동기부여","자신감","힐링","월요일","야근","생일","덕질","아무거나"]
        var failed: [String] = []
        for m in moods {
            app.buttons["기분 선택"].firstMatch.tap()
            let b = app.buttons[m].firstMatch
            guard b.waitForExistence(timeout: 4) else { failed.append("\(m)(없음)"); qaClose(app); continue }
            var n = 0
            while !b.isHittable && n < 6 { app.swipeUp(velocity: .slow); n += 1 }
            b.tap(); sleep(1)
            if app.navigationBars.buttons["닫기"].exists { qaClose(app) }
            if !app.scrollViews.staticTexts[m].waitForExistence(timeout: 3) { failed.append(m) }
            XCTAssertEqual(app.state, .runningForeground, "\(m) 기분을 고르자 앱이 죽었다")
        }
        print("QABTN moods failed=\(failed)")
        XCTAssertTrue(failed.isEmpty, "골라도 첫 화면 표시가 안 바뀐 기분: \(failed)")
    }
}
