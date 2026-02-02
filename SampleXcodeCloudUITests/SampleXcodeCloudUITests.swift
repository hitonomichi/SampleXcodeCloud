//
//  SampleXcodeCloudUITests.swift
//  SampleXcodeCloudUITests
//
//  Created by 高浜一道 on 2026/02/02.
//

import XCTest

final class SampleXcodeCloudUITests: XCTestCase {

    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
    }

    @MainActor
    func test_画面1へタップ_文化遺産が表示される() throws {
        RootViewRobot(app: app)
            .tapFirstCell()
            .assertContainsText("法隆寺地域の仏教建造物")
            .navigationBack()
    }

    @MainActor
    func test_画面2へタップ_自然遺産が表示される() throws {
        RootViewRobot(app: app)
            .tapSecondCell()
            .assertContainsText("白神山地")
            .assertNotContainsText("法隆寺地域の仏教建造物")
            .navigationBack()
    }
}
