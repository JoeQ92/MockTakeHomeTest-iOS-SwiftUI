//
//  RickMortyService.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//

import Foundation

protocol RickMortyServiceType {
    func fetchCharacters(page: Int) async throws -> CharacterResponse
    func fetchLocations(page: Int) async throws -> LocationResponse
    func fetchEpisodes(page: Int) async throws -> EpisodeResponse
}

struct RickMortyService: RickMortyServiceType {

    private let downloader: URLSessionType

    init(downloader: URLSessionType = URLSession.shared) {
        self.downloader = downloader
    }

    func fetchCharacters(page: Int) async throws -> CharacterResponse {
        let endpoint = RickMortyEndpoint.characters(page: page)
        let data = try await downloader.httpData(from: endpoint.asURLRequest())
        return try JSONDecoder.default.decode(CharacterResponse.self, from: data)
    }

    func fetchLocations(page: Int) async throws -> LocationResponse {
        let endpoint = RickMortyEndpoint.locations(page: page)
        let data = try await downloader.httpData(from: endpoint.asURLRequest())
        return try JSONDecoder.default.decode(LocationResponse.self, from: data)
    }

    func fetchEpisodes(page: Int) async throws -> EpisodeResponse {
        let endpoint = RickMortyEndpoint.episodes(page: page)
        let data = try await downloader.httpData(from: endpoint.asURLRequest())
        return try JSONDecoder.default.decode(EpisodeResponse.self, from: data)
    }
}
