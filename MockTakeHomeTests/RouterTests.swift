//
//  RouterTests.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/05/2026.
//

import Testing
@testable import MockTakeHome

@MainActor
struct RouterTests {

    @Test func testInitialPathIsEmpty() {
        let sut = Router()
        #expect(sut.path.isEmpty)
    }

    @Test func testShowDetailCharacter() {
        let sut = Router()
        sut.showDetail(item: .character(Character.mock1))
        #expect(sut.path == [.character(Character.mock1)])
    }

    @Test func testShowDetailLocation() {
        let sut = Router()
        sut.showDetail(item: .location(Location.mock1))
        #expect(sut.path == [.location(Location.mock1)])
    }

    @Test func testShowDetailEpisode() {
        let sut = Router()
        sut.showDetail(item: .episode(Episode.mock1))
        #expect(sut.path == [.episode(Episode.mock1)])
    }

    @Test func testGoBack() {
        let sut = Router()
        sut.showDetail(item: .character(Character.mock1))
        sut.goBack()
        #expect(sut.path.isEmpty)
    }

    @Test func testGoBackFromEmptyPath() {
        let sut = Router()
        sut.goBack()
        #expect(sut.path.isEmpty)
    }

}
