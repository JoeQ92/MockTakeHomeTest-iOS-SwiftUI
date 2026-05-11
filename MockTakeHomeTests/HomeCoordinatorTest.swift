//
//  HomeCoordinatorTest.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 20/04/2026.
//

import Testing
import UIKit
@testable import MockTakeHome

@MainActor
struct HomeCoordinatorTest {

    @Test func testStart() {
        let navigationController = UINavigationController()
        let sut = HomeCoordinator(navigationController: navigationController, rickMortyService: MockRickMortyService())
        sut.start()

        #expect(navigationController.topViewController is HomeViewController)
    }

    @Test func testSelectItem() {
        let navigationController = UINavigationController()
        let sut = HomeCoordinator(navigationController: navigationController, rickMortyService: MockRickMortyService())
        sut.start()
        sut.showDetail(item: Character.mock1)

        #expect(navigationController.topViewController is DetailsViewController)
    }
}
