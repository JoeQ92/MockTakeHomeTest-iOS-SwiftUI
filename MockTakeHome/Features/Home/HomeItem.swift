//
//  HomeItem.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 18/02/2026.
//

import Foundation

enum HomeItem: Hashable, Sendable {
    case character(Character)
    case location(Location)
    case episode(Episode)

    var title: String {
        switch self {
        case let .character(character): return character.name
        case let .location(location): return location.name
        case let .episode(episode): return episode.name
        }
    }
}
