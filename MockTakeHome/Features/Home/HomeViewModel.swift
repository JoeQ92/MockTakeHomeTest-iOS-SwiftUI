//
//  HomeViewModel.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import Foundation

protocol HomeViewModelType {
    func fetchAllInitialPages() async
    func fetchNextPage() async
    func fetchPreviousPage() async
    func selectFilter(_ section: HomeSection)
    func selectItem(_ item: HomeCellItemType)
    func clearError()

    var characters: PageData<Character> { get }
    var locations: PageData<Location> { get }
    var episodes: PageData<Episode> { get }
    var selectedFilter: HomeSection { get }
    var isLoading: Bool { get }
    var isPreviousPageEnabled: Bool { get }
    var isNextPageEnabled: Bool { get }
    var error: HomeViewModelError? { get }
}

struct PageData<T: HomeCellItemType> {
    var list: [T] = []
    var prevPage: Int?
    var nextPage: Int?
}

enum HomeViewModelError: Error {
    case fetchInitialPages
    case fetchNextPage
    case fetchPreviousPage

    var title: String { "Error" }

    var description: String {
        switch self {
        case .fetchInitialPages:
            return "Failed to fetch initial pages"
        case .fetchNextPage:
            return "Failed to fetch next page"
        case .fetchPreviousPage:
            return "Failed to fetch previous page"
        }
    }
}

@MainActor
@Observable
final class HomeViewModel: HomeViewModelType {
    private let coordinator: HomeCoordinatorType
    private let rickMortyService: RickMortyServiceType
    var characters = PageData<Character>()
    var locations = PageData<Location>()
    var episodes = PageData<Episode>()
    var selectedFilter: HomeSection = .characters
    var isLoading: Bool = false
    var isPreviousPageEnabled: Bool { !isLoading && getPages(for: selectedFilter).prevPage != nil }
    var isNextPageEnabled: Bool { !isLoading && getPages(for: selectedFilter).nextPage != nil }
    var error: HomeViewModelError?

    init(coordinator: HomeCoordinatorType, rickMortyService: RickMortyServiceType) {
        self.coordinator = coordinator
        self.rickMortyService = rickMortyService
    }

    func fetchAllInitialPages() async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }
        do {
            async let characterResponse = fetchCharacters(page: 1)
            async let locationsResponse = fetchLocations(page: 1)
            async let episodesResponse = fetchEpisodes(page: 1)

            let characters = try await PageData(list: characterResponse.results,
                                                prevPage: characterResponse.info.prevInt,
                                                nextPage: characterResponse.info.nextInt)
            let locations = try await PageData(list: locationsResponse.results,
                                               prevPage: locationsResponse.info.prevInt,
                                               nextPage: locationsResponse.info.nextInt)
            let episodes = try await PageData(list: episodesResponse.results,
                                              prevPage: episodesResponse.info.prevInt,
                                              nextPage: episodesResponse.info.nextInt)

            (self.characters, self.locations, self.episodes) = (characters, locations, episodes)
        } catch {
            self.error = .fetchInitialPages
        }
    }

    func fetchNextPage() async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }
        do {
            try await fetch(section: selectedFilter, page: getPages(for: selectedFilter).nextPage)
        } catch {
            self.error = .fetchNextPage
        }
    }

    func fetchPreviousPage() async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }
        do {
            try await fetch(section: selectedFilter, page: getPages(for: selectedFilter).prevPage)
        } catch {
            self.error = .fetchPreviousPage
        }
    }

    func selectFilter(_ section: HomeSection) {
        selectedFilter = section
    }

    func selectItem(_ item: HomeCellItemType) {
        coordinator.showDetail(item: item)
    }

    func clearError() {
        error = nil
    }
}

private extension HomeViewModel {
    func fetchCharacters(page: Int) async throws -> CharacterResponse {
        return try await rickMortyService.fetchCharacters(page: page)
    }

    func fetchLocations(page: Int) async throws -> LocationResponse {
        return try await rickMortyService.fetchLocations(page: page)
    }

    func fetchEpisodes(page: Int) async throws -> EpisodeResponse {
        return try await rickMortyService.fetchEpisodes(page: page)
    }

    func fetch(section: HomeSection, page: Int?) async throws {
        guard let page else { throw FetchError.pageNil }

        switch section {
        case .characters:
            let response = try await fetchCharacters(page: page)
            characters = PageData(list: response.results, prevPage: response.info.prevInt, nextPage: response.info.nextInt)
        case .locations:
            let response = try await fetchLocations(page: page)
            locations = PageData(list: response.results, prevPage: response.info.prevInt, nextPage: response.info.nextInt)
        case .episodes:
            let response = try await fetchEpisodes(page: page)
            episodes = PageData(list: response.results, prevPage: response.info.prevInt, nextPage: response.info.nextInt)
        }
    }

    enum FetchError: Error { case pageNil }

    func getPages(for section: HomeSection) -> (prevPage: Int?, nextPage: Int?) {
        switch section {
        case .characters: return (characters.prevPage, characters.nextPage)
        case .locations: return (locations.prevPage, locations.nextPage)
        case .episodes: return (episodes.prevPage, episodes.nextPage)
        }
    }
}
