//
//  Episode+Mock.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

import Foundation

extension Episode {
    static let mock1 = Episode(
        id: 1,
        name: TestData.Episode1.name,
        airDate: "December 2, 2013",
        episode: "S01E01",
        characters: ["https://rickandmortyapi.com/api/character/1"],
        url: "https://rickandmortyapi.com/api/episode/1",
        created: Date()
    )

    static let mock2 = Episode(
        id: 2,
        name: TestData.Episode2.name,
        airDate: "December 9, 2013",
        episode: "S01E02",
        characters: ["https://rickandmortyapi.com/api/character/1"],
        url: "https://rickandmortyapi.com/api/episode/2",
        created: Date()
    )
}
