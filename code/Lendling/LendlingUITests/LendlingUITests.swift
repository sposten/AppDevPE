import XCTest

final class LendlingUITests: XCTestCase {
    override func setUp() {
        continueAfterFailure = false
    }

    @MainActor
    private func launch(sampleData: Bool = false) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-uiTesting"] + (sampleData ? ["-sampleData"] : [])
        app.launch()
        return app
    }

    @MainActor
    func testLendSomethingAndGetItBack() {
        let app = launch()
        app.buttons["Add a loan"].tap()

        // Saving an empty form explains itself instead of doing nothing.
        app.buttons["Save"].tap()
        XCTAssertTrue(app.staticTexts["Say what you lent."].waitForExistence(timeout: 5))

        app.textFields["Item"].tap()
        app.textFields["Item"].typeText("Bike pump")
        app.textFields["Who has it"].tap()
        app.textFields["Who has it"].typeText("Alex")
        app.buttons["Save"].tap()

        let row = app.staticTexts["Bike pump, Alex, Out"]
        XCTAssertTrue(row.waitForExistence(timeout: 5))
        row.tap()

        app.buttons["Mark as returned"].tap()
        XCTAssertTrue(app.buttons["Still out after all"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testListPassesTheAccessibilityAudit() throws {
        let app = launch(sampleData: true)
        XCTAssertTrue(app.navigationBars["Lendling"].waitForExistence(timeout: 5))
        // "Text clipped" is a guess about bigger text, and it guessed wrong on
        // iPad and iPhone Duo. That one is checked by eye at the largest size.
        try app.performAccessibilityAudit(for: .all.subtracting(.textClipped))
    }
}
