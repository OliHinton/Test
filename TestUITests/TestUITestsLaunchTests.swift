//
//  TestUITestsLaunchTests.swift
//  TestUITests
//
//  Created by Oli Hinton on 07/10/2026.
//

import XCTest

final class ContactsUITests: XCTestCase {
    
    func testAddingAContactShowsItInTheList() {
        let app = XCUIApplication()
        app.launch()
        
        app.buttons["Add contact"].tap()
        
        let nameField = app.textFields["Full name"]
        nameField.tap()
        nameField.typeText("Test Person")
        
        let emailField = app.textFields["Email"]
        emailField.tap()
        emailField.typeText("test@example.com")
        
        app.buttons["Save"].tap()
        
        XCTAssertTrue(app.staticTexts["Test Person"].waitForExistence(timeout: 2))
    }
}

