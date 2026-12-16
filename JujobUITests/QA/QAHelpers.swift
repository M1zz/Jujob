import XCTest

/// QA 공용: 한국어로 고정해 켜고, 온보딩이 나오면 건너뛴다.
extension XCTestCase {
    func qaLaunch(_ app: XCUIApplication = XCUIApplication(), lang: String = "ko", locale: String = "ko_KR") -> XCUIApplication {
        app.launchArguments = ["-AppleLanguages", "(\(lang))", "-AppleLocale", locale]
        app.launch()
        let skip = app.buttons["건너뛰기"]
        if skip.waitForExistence(timeout: 3) { skip.tap() }
        _ = app.collectionViews.firstMatch.waitForExistence(timeout: 10)
        return app
    }

    func qaRelaunch(_ app: XCUIApplication) {
        app.terminate()
        app.launch()
        _ = app.collectionViews.firstMatch.waitForExistence(timeout: 10)
    }

    /// 위쪽 큰 카드에 보이는 주접 문장
    func qaCardText(_ app: XCUIApplication) -> String {
        app.collectionViews.firstMatch.staticTexts.firstMatch.label
    }

    func qaShot(_ app: XCUIApplication, _ name: String) {
        let a = XCTAttachment(screenshot: app.screenshot())
        a.name = name; a.lifetime = .keepAlways; add(a)
    }

    func qaTree(_ app: XCUIApplication, _ name: String) {
        let a = XCTAttachment(string: app.debugDescription)
        a.name = name; a.lifetime = .keepAlways; add(a)
    }

    func qaClose(_ app: XCUIApplication) {
        let x = app.navigationBars.buttons["닫기"].firstMatch
        if x.exists { x.tap() } else { app.buttons["닫기"].firstMatch.tap() }
        sleep(1)
    }

    /// 아래쪽 설정 목록에서 요소가 보일 때까지 끌어올린다
    func qaScrollTo(_ el: XCUIElement, in app: XCUIApplication, max: Int = 12) {
        var n = 0
        while !(el.exists && el.isHittable) && n < max {
            app.scrollViews.element(boundBy: app.scrollViews.count > 1 ? 1 : 0).swipeUp(velocity: .slow)
            n += 1
        }
    }
}
