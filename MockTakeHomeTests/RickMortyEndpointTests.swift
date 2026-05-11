//
//  RickMortyEndpointTests.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 20/02/2026.
//

import Foundation
import Testing
@testable import MockTakeHome

@MainActor
struct RickMortyEndpointTests {

    @Test func testBaseURL() throws {
        let request = try RickMortyEndpoint.characters(page: 1).asURLRequest()
        #expect(request.url?.scheme == "https")
        #expect(request.url?.host == "rickandmortyapi.com")
    }

    @Test func testHttpMethod() throws {
        let request = try RickMortyEndpoint.characters(page: 1).asURLRequest()
        #expect(request.httpMethod == "GET")
    }

    @Test func testNoHeaders() {
        #expect(RickMortyEndpoint.characters(page: 1).headers == nil)
    }

    @Test func testCharactersPath() throws {
        let request = try RickMortyEndpoint.characters(page: 1).asURLRequest()
        #expect(request.url?.path == "/api/character")
    }

    @Test func testLocationsPath() throws {
        let request = try RickMortyEndpoint.locations(page: 1).asURLRequest()
        #expect(request.url?.path == "/api/location")
    }

    @Test func testEpisodesPath() throws {
        let request = try RickMortyEndpoint.episodes(page: 1).asURLRequest()
        #expect(request.url?.path == "/api/episode")
    }

    @Test func testPageQueryItem() throws {
        let request = try RickMortyEndpoint.characters(page: 3).asURLRequest()
        #expect(request.url?.query == "page=3")
    }
}
