//
//  XCTestCase+Extensions.swift
//  iOS Bootcamp by Mohammad Azam E2EUITests
//

import XCTest

extension XCTestCase {

    /// Launches the app in the test environment and navigates to the Section 15 (HelloCoffeeApp) screen.
    func launchSection15Screen() -> XCUIApplication {
        let app = XCUIApplication()
        continueAfterFailure = false

        app.launchEnvironment = ["ENV": "TEST"]
        app.launch()

        // The app opens on ContentView; navigate to Section 15 (HelloCoffeeApp)
        app.staticTexts["one"].tap()

        // The row's HStack is merged into a single button whose label starts with
        // "Section 15", so match on the button rather than a static text.
        let section15 = app.buttons.matching(
            NSPredicate(format: "label BEGINSWITH %@", "Section 15")
        ).firstMatch

        // List rows are lazy; scroll until the row has been loaded.
        var attempts = 0
        while !section15.exists && attempts < 10 {
            app.swipeUp()
            attempts += 1
        }
        XCTAssertTrue(section15.waitForExistence(timeout: 5))
        section15.tap()

        return app
    }
}
