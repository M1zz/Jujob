import XCTest

/// 접근성 자동 점검 — 홈과 설정에서 Xcode 의 접근성 감사를 돈다.
final class AccessibilityAuditTests: XCTestCase {
    override func setUp() {
        continueAfterFailure = false
    }

    func testHomeAccessibility() throws {
        let app = qaLaunch()
        // 대비는 빼고 본다: 노을 그라데이션 위 글자(실제 5:1 이상)를 감사가 잘못 걸러낸다. 색은 JujobCoreTests 가 값으로 잰다.
        try app.performAccessibilityAudit(for: .all.subtracting(.contrast))
    }

    func testSettingsAccessibility() throws {
        let app = qaLaunch()
        app.buttons["설정"].firstMatch.tap()
        XCTAssertTrue(app.navigationBars["설정"].waitForExistence(timeout: 5))
        try app.performAccessibilityAudit()
    }
}
