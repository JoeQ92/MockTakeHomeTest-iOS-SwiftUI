//
//  HomeItem.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 18/02/2026.
//

import Foundation

nonisolated enum HomeItem: Hashable, Sendable {
    case character(Character)
    case location(Location)
    case episode(Episode)

    var content: HomeCellItemType {
        switch self {
        case let .character(character): return character
        case let .location(location): return location
        case let .episode(episode): return episode
        }
    }
}
