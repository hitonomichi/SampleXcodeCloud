import XCTest

final class RootViewRobot {

    private let app: XCUIApplication

    init(app: XCUIApplication) {
        self.app = app
    }

    @discardableResult
    func tapFirstCell() -> FirstViewRobot {
        app.tables.cells.staticTexts["画面1へ"].tap()
        return FirstViewRobot(app: app)
    }

    @discardableResult
    func tapSecondCell() -> SecondViewRobot {
        app.tables.cells.staticTexts["画面2へ"].tap()
        return SecondViewRobot(app: app)
    }
}
