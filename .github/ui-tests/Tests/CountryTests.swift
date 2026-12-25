import XCTest

final class CountryTests: AppTestCase {
    func testOpensACountryAndGoesBack() throws {
        waitFor(app.staticTexts["Albania"].exists ? app.staticTexts["Albania"] : app.buttons["Albania"])
        try screenshot("countries")

        app.descendants(matching: .any)["Austria"].firstMatch.tap()
        waitFor(app.buttons["Back"])
        XCTAssertTrue((app.textViews.firstMatch.value as? String)?.contains("Capital: Vienna") == true)
        sleep(1)
        try screenshot("country")

        app.buttons["Back"].tap()
        waitFor(app.descendants(matching: .any)["Azerbaijan"].firstMatch)
    }
}
