//
//  HomeViewModelErrorTests.swift
//  MockTakeHomeTests
//
//  Created by Joe Quesne on 19/02/2026.
//

import Testing
@testable import MockTakeHome

@MainActor
struct HomeViewModelErrorTests {

    private let sut = HomeViewModel(router: MockRouter(), rickMortyService: MockRickMortyServiceError())

    @Test func testFetchAllError() async {
        await sut.fetchAllInitialPages()
        #expect(sut.error == .fetchInitialPages)
    }

    @Test func testFetchNextPageError() async {
        await sut.fetchNextPage()
        #expect(sut.error == .fetchNextPage)
    }

    @Test func testFetchPreviousPageError() async {
        await sut.fetchPreviousPage()
        #expect(sut.error == .fetchPreviousPage)
    }

    @Test func testClearError() async {
        #expect(sut.error == nil)
        await sut.fetchAllInitialPages()
        #expect(sut.error == .fetchInitialPages)
        #expect(sut.isErrorAlertPresented == true)
        sut.isErrorAlertPresented = false
        #expect(sut.error == nil)
    }
}
