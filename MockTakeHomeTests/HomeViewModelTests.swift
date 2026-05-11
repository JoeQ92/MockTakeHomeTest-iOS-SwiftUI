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
    
    private let sut = HomeViewModel(coordinator: MockHomeCoordinator(), rickMortyService: MockRickMortyService())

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
        #expect(sut.characters.list.isEmpty)
        #expect(sut.locations.list.isEmpty)
        #expect(sut.episodes.list.isEmpty)
        await sut.fetchAllInitialPages()
        #expect(!sut.characters.list.isEmpty)
        #expect(!sut.locations.list.isEmpty)
        #expect(!sut.episodes.list.isEmpty)
    }

    @Test func testFetchNextPage() async {
        await sut.fetchAllInitialPages()
        #expect(sut.characters.nextPage == 2)
        #expect(sut.locations.nextPage == 2)
        #expect(sut.episodes.nextPage == 2)

        sut.selectFilter(.characters)
        await sut.fetchNextPage()
        #expect(sut.characters.nextPage == nil)
        #expect(sut.characters.prevPage == 1)
    }

    @Test func testFetchPreviousPage() async {
        await sut.fetchAllInitialPages()
        #expect(sut.characters.prevPage == nil)
        #expect(sut.locations.prevPage == nil)
        #expect(sut.episodes.prevPage == nil)

        sut.selectFilter(.characters)
        await sut.fetchNextPage()
        await sut.fetchPreviousPage()
        #expect(sut.characters.nextPage == 2)
        #expect(sut.characters.prevPage == nil)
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
        let mockCoordinator = MockHomeCoordinator()
        let sut = HomeViewModel(coordinator: mockCoordinator, rickMortyService: MockRickMortyService())

        sut.selectItem(mockItem)

        #expect(mockCoordinator.selectedItem?.title == mockItem.title)
    }
}
