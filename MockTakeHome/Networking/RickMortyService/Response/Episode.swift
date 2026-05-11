//
//  Episode.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 15/02/2026.
//

import Foundation

struct EpisodeResponse: Decodable, Hashable, Sendable {
    let info: Info
    let results: [Episode]
}

nonisolated struct Episode: Decodable, Hashable, Sendable {
    let id: Int
    let name: String
    let airDate: String
    let episode: String
    let characters: [String]
    let url: String
    let created: Date
}
