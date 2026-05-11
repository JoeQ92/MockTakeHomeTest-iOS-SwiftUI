//
//  HomeSection.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 18/02/2026.
//

import Foundation

nonisolated enum HomeSection: Int, Hashable, Sendable, CaseIterable {
    case characters, locations, episodes

    var title: String {
        switch self {
        case .characters: return "Characters"
        case .locations: return "Locations"
        case .episodes: return "Episodes"
        }
    }
}
