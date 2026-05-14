//
//  HomeViewModel.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import Foundation

struct PageData<T> {
    var list: [T] = []
    var prevPage: Int?
    var nextPage: Int?
}

enum HomeViewModelError: LocalizedError {
    case fetchInitialPages
    case fetchNextPage
    case fetchPreviousPage

    var errorDescription: String? {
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
final class HomeViewModel {
    private let router: RouterType
    private let rickMortyService: RickMortyServiceType

    private var characters = PageData<Character>()
    private var locations = PageData<Location>()
    private var episodes = PageData<Episode>()

    var selectedFilter: HomeSection = .characters
    var isLoading: Bool = false
    var isPreviousPageEnabled: Bool { !isLoading && getPages(for: selectedFilter).prevPage != nil }
    var isNextPageEnabled: Bool { !isLoading && getPages(for: selectedFilter).nextPage != nil }
    var error: HomeViewModelError?
    var isErrorAlertPresented: Bool {
        get { error != nil }
        set { if !newValue { error = nil } }
    }
    var currentItems: [HomeItem] {
        switch selectedFilter {
        case .characters: characters.list.map { .character($0) }
        case .locations: locations.list.map { .location($0) }
        case .episodes: episodes.list.map { .episode($0) }
        }
    }

    init(router: RouterType, rickMortyService: RickMortyServiceType) {
        self.router = router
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

    func selectItem(_ item: HomeItem) {
        router.showDetail(item: item)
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
