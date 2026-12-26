//
//  iOS_Bootcamp_by_Mohammad_Azam_E2EUITests.swift
//  iOS Bootcamp by Mohammad Azam E2EUITests
//
//  Created by Vinit Kumar on 06/12/26.
//

import XCTest

// MARK: - Shared helpers
/*
private enum TestServer {
    static let baseURL = URL(string: "https://island-bramble.glitch.me")!

    /// Removes every order stored on the test backend.
    static func clearOrders() async throws {
        guard let url = URL(string: "/test/clear-orders", relativeTo: baseURL) else {
            return
        }
        _ = try await URLSession.shared.data(from: url)
    }
}

private extension XCTestCase {
    /// Launches the app configured for the test environment.
    func launchApp() -> XCUIApplication {
        continueAfterFailure = false

        let app = XCUIApplication()
        app.launchEnvironment = ["ENV": "TEST"]
        app.launch()
        return app
    }
}

private extension XCUIElement {
    /// Taps the element and types the given text into it.
    func tapAndType(_ text: String) {
        tap()
        typeText(text)
    }
}

// MARK: - Adding an order

final class when_adding_a_new_coffee_order: XCTestCase {
    private var app: XCUIApplication!

    // called before running each test
    override func setUp() {
        super.setUp()
        app = launchApp()

        // go to place order screen
        app.buttons["addNewOrderButton"].tap()

        // fill out the text fields
        app.textFields["name"].tapAndType("John")
        app.textFields["coffeeName"].tapAndType("Hot Coffee")
        app.textFields["price"].tapAndType("4.50")

        // place the order
        app.buttons["placeOrderButton"].tap()
    }

    // called after running each test
    override func tearDown() async throws {
        try await TestServer.clearOrders()
        try await super.tearDown()
    }

    func test_should_display_coffee_order_in_list_successfully() {
        XCTAssertEqual("John", app.staticTexts["orderNameText"].label)
        XCTAssertEqual(
            "Hot Coffee (Medium)",
            app.staticTexts["coffeeNameAndSizeText"].label
        )
        XCTAssertEqual("$4.50", app.staticTexts["coffeePriceText"].label)
    }
}

// MARK: - Empty state

final class when_app_is_launched_with_no_orders: XCTestCase {

    func test_should_make_sure_no_orders_message_is_displayed() {
        let app = launchSection15Screen()

        let noOrdersText = app.staticTexts["noOrdersText"]
        XCTAssertTrue(noOrdersText.waitForExistence(timeout: 5))
        XCTAssertEqual("No orders found", noOrdersText.label)
    }

    private func launchSection15Screen() -> XCUIApplication {
        let app = launchApp()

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
*/
