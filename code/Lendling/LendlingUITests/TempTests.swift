import XCTest
final class TempTests: XCTestCase {
    @MainActor func testDetail() throws {
        let app = XCUIApplication(); app.launchArguments = ["-uiTesting","-sampleData"]; app.launch()
        app.staticTexts["Cordless drill, Jordan, Overdue by 4 days"].tap()
        XCTAssertTrue(app.buttons["Mark as returned"].waitForExistence(timeout: 5))
        try app.performAccessibilityAudit { i in print("AUDIT", i.compactDescription, "|", i.element?.label ?? "no element"); return true }
    }
}
