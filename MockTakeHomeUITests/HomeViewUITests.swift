//
//  HomeViewUITests.swift
//  HomeViewUITests
//
//  Created by Joe Quesne on 11/02/2026.
//

import XCTest

final class HomeViewUITests: XCTestCase {
    private var app: XCUIApplication!

    // MARK: - Elements
    private var collectionView: XCUIElement { app.collectionViews[AccessibilityIdentifiers.Home.collectionView()] }
    private var nextButton: XCUIElement { app.buttons[AccessibilityIdentifiers.Home.nextButton()] }
    private var prevButton: XCUIElement { app.buttons[AccessibilityIdentifiers.Home.previousButton()] }
    private var filter: XCUIElement { app.segmentedControls[AccessibilityIdentifiers.Home.filter()] }
    private var firstCell: XCUIElement { collectionView.cells.element(boundBy: 0) }
    private var secondCell: XCUIElement { collectionView.cells.element(boundBy: 1) }
    private var firstCellLabel: XCUIElement { firstCell.staticTexts.firstMatch }
    private var secondCellLabel: XCUIElement { secondCell.staticTexts.firstMatch }

    // MARK: - Setup & Teardown
    override func setUpWithError() throws {
        try super.setUpWithError()

        continueAfterFailure = false

        app = XCUIApplication()
        app.launchArguments = ["-useMockData"]
        app.launch()
    }

    override func tearDownWithError() throws {
        app.terminate()
        app = nil
        try super.tearDownWithError()
    }

    // MARK: - Tests
    func testShowsCharacterList() throws {
        XCTAssert(firstCellLabel.wait(for: \.label, toEqual: TestData.Character1.name, timeout: 2))
        XCTAssert(secondCellLabel.wait(for: \.label, toEqual: TestData.Character2.name, timeout: 2))
    }

    func testPagination() throws {
        /// Page 1 (on app launch)
        XCTAssert(nextButton.waitForExistence(timeout: 2), "Next button should appear")
        XCTAssert(prevButton.waitForExistence(timeout: 2), "Previous button should appear")

        XCTAssert(nextButton.isEnabled, "Next button should be enabled on page 1 (mock data has 2 pages)")
        XCTAssert(!prevButton.isEnabled, "Previous button should be disabled on page 1")

        /// Tap next page -> Page 2
        nextButton.tap()
        XCTAssert(nextButton.wait(for: \.isEnabled, toEqual: false, timeout: 2),
                       "Next button should be disabled on page 2 (mock data has 2 pages)")
        XCTAssert(prevButton.wait(for: \.isEnabled, toEqual: true, timeout: 2),
                      "Previous button should be enabled on page 2")

        /// Tap previous page -> Page 1 again
        prevButton.tap()
        XCTAssert(nextButton.wait(for: \.isEnabled, toEqual: true, timeout: 2),
                  "Next button should be enabled on page 1 (mock data has 2 pages)")
        XCTAssert(prevButton.wait(for: \.isEnabled, toEqual: false, timeout: 2),
                  "Previous button should be disabled on page 1")
    }

    /// Check the correct collection view cells are displayed after filtering
    func testFiltering() throws {
        XCTAssert(filter.waitForExistence(timeout: 2))

        /// Characters filter is on by default on launch
        let charactersButton = filterButton(HomeSection.characters)
        XCTAssert(charactersButton.isSelected, "Characters filter should be selected by default on launch")
        XCTAssert(firstCellLabel.wait(for: \.label, toEqual: TestData.Character1.name, timeout: 1))
        XCTAssert(secondCellLabel.wait(for: \.label, toEqual: TestData.Character2.name, timeout: 1))

        /// Tap episodes filter
        filterButton(HomeSection.episodes).tap()
        XCTAssert(firstCellLabel.wait(for: \.label, toEqual: TestData.Episode1.name, timeout: 1))
        XCTAssert(secondCellLabel.wait(for: \.label, toEqual: TestData.Episode2.name, timeout: 1))

        /// Tap Locations filter
        filterButton(HomeSection.locations).tap()
        XCTAssert(firstCellLabel.wait(for: \.label, toEqual: TestData.Location1.name, timeout: 1))
        XCTAssert(secondCellLabel.wait(for: \.label, toEqual: TestData.Location2.name, timeout: 1))

        /// Tap characters filter
        filterButton(HomeSection.characters).tap()
        XCTAssert(firstCellLabel.wait(for: \.label, toEqual: TestData.Character1.name, timeout: 1))
        XCTAssert(secondCellLabel.wait(for: \.label, toEqual: TestData.Character2.name, timeout: 1))
    }

    func testNavigationToDetailsView() throws {

        XCTAssertTrue(firstCell.waitForExistence(timeout: 2))
        let expectedTitle = firstCellLabel.label

        /// Navigate to DetailsViewController
        firstCell.tap()

        let navBar = app.navigationBars.firstMatch
        let navBarTitle = navBar.staticTexts[expectedTitle]

        XCTAssert(navBarTitle.waitForExistence(timeout: 2),
                  "Navigation bar title should be '\(expectedTitle)' after navigating to DetailsViewController")
    }

}

private extension HomeViewUITests {

    private func filterButton(_ section: HomeSection) -> XCUIElement {
        filter.buttons[section.title]
    }
}
