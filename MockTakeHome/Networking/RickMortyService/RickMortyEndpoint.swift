//
//  RickMortyEndpoint.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//

import Foundation

enum RickMortyEndpoint: Endpoint {

    case characters(page: Int)
    case locations(page: Int)
    case episodes(page: Int)

    var method: HTTPMethod {
        return .get
    }

    var scheme: String {
        return "https"
    }

    var host: String {
        return "rickandmortyapi.com"
    }

    var path: String {
        switch self {
        case .characters: return "/api/character"
        case .locations: return "/api/location"
        case .episodes: return "/api/episode"
        }
    }

    var headers: [Header]? {
        nil
    }

    var queryItems: [URLQueryItem]? {
        switch self {
        case let .characters(page),
             let .episodes(page),
             let .locations(page):
            return [.init(name: "page", value: "\(page)")]
        }
    }

    var body: (any Encodable)? {
        nil
    }
}
