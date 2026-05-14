//
//  HomeViewModelTests.swift
//  HomeViewModelTests
//
//  Created by Joe Quesne on 11/02/2026.
//

import Testing
@testable import MockTakeHome

@MainActor
struct HomeViewModelTests {
    
    private let sut = HomeViewModel(router: MockRouter(), rickMortyService: MockRickMortyService())

    @Test func testSelectFilter() async {
        #expect(sut.selectedFilter == .characters)

        sut.selectFilter(.episodes)
        #expect(sut.selectedFilter == .episodes)

        sut.selectFilter(.locations)
        #expect(sut.selectedFilter == .locations)

        sut.selectFilter(.characters)
        #expect(sut.selectedFilter == .characters)
    }

    @Test func testFetchAllInitialPages() async {
        #expect(sut.currentItems.isEmpty)
        await sut.fetchAllInitialPages()

        sut.selectFilter(.characters)
        #expect(!sut.currentItems.isEmpty)

        sut.selectFilter(.locations)
        #expect(!sut.currentItems.isEmpty)

        sut.selectFilter(.episodes)
        #expect(!sut.currentItems.isEmpty)
    }

    @Test func testFetchNextPage() async {
        await sut.fetchAllInitialPages()
        sut.selectFilter(.characters)
        #expect(sut.isNextPageEnabled)

        await sut.fetchNextPage()
        #expect(!sut.isNextPageEnabled)
        #expect(sut.isPreviousPageEnabled)
    }

    @Test func testFetchPreviousPage() async {
        await sut.fetchAllInitialPages()
        sut.selectFilter(.characters)
        #expect(!sut.isPreviousPageEnabled)

        await sut.fetchNextPage()
        await sut.fetchPreviousPage()
        #expect(sut.isNextPageEnabled)
        #expect(!sut.isPreviousPageEnabled)
    }

    @Test func testIsLoadingFalseAfterFetch() async {
        #expect(!sut.isLoading)
        await sut.fetchAllInitialPages()
        #expect(!sut.isLoading)
    }

    @Test func testPaginationEnabledAfterFetch() async {
        #expect(!sut.isPreviousPageEnabled)
        #expect(!sut.isNextPageEnabled)

        await sut.fetchAllInitialPages()

        #expect(!sut.isPreviousPageEnabled)
        #expect(sut.isNextPageEnabled)
    }

    @Test func testPaginationEnabledAfterNextPage() async {
        await sut.fetchAllInitialPages()
        await sut.fetchNextPage()

        #expect(sut.isPreviousPageEnabled)
        #expect(!sut.isNextPageEnabled)
    }

    @Test func testSelectItem() async {
        let mockItem = Character.mock1
        let mockRouter = MockRouter()
        let sut = HomeViewModel(router: mockRouter, rickMortyService: MockRickMortyService())

        sut.selectItem(.character(mockItem))

        #expect(mockRouter.selectedItem?.title == mockItem.name)
    }
}
