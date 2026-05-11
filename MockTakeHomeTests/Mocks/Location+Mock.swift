//
//  Location+Mock.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

import Foundation

extension Location {
    static let mock1 = Location(
        id: 1,
        name: TestData.Location1.name,
        type: "Planet",
        dimension: "Dimension C-137",
        residents: ["https://rickandmortyapi.com/api/character/1"],
        url: "https://rickandmortyapi.com/api/location/1",
        created: Date()
    )

    static let mock2 = Location(
        id: 3,
        name: TestData.Location2.name,
        type: "Space station",
        dimension: "Unknown",
        residents: ["https://rickandmortyapi.com/api/character/8"],
        url: "https://rickandmortyapi.com/api/location/3",
        created: Date()
    )
}
