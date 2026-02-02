import XCTest

final class SecondViewRobot {

    private let app: XCUIApplication

    init(app: XCUIApplication) {
        self.app = app
    }

    @discardableResult
    func assertContainsText(_ text: String) -> Self {
        let textView = app.textViews.firstMatch
        XCTAssertTrue(textView.waitForExistence(timeout: 5))
        let content = textView.value as? String ?? ""
        XCTAssertTrue(content.contains(text), "'\(text)' がテキストに含まれていません")
        return self
    }

    @discardableResult
    func assertNotContainsText(_ text: String) -> Self {
        let textView = app.textViews.firstMatch
        XCTAssertTrue(textView.waitForExistence(timeout: 5))
        let content = textView.value as? String ?? ""
        XCTAssertFalse(content.contains(text), "'\(text)' がテキストに含まれていないはずです")
        return self
    }

    @discardableResult
    func navigationBack() -> RootViewRobot {
        app.navigationBars.buttons.firstMatch.tap()
        return RootViewRobot(app: app)
    }
}
