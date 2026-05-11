//
//  Location.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 15/02/2026.
//

import Foundation

struct LocationResponse: Decodable, Hashable, Sendable {
    let info: Info
    let results: [Location]
}

nonisolated struct Location: Decodable, Hashable, Sendable {
    let id: Int
    let name: String
    let type: String
    let dimension: String
    let residents: [String]
    let url: String
    let created: Date
}
