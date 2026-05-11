//
//  Character+Mock.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

import Foundation

extension Character {
    static let mock1: Character = Character(
        id: 1,
        name: TestData.Character1.name,
        status: "Alive",
        species: "Human",
        type: "",
        gender: "Male",
        origin: LocationReference(name: "Earth", url: "https://rickandmortyapi.com/api/location/1"),
        location: LocationReference(name: "Earth", url: "https://rickandmortyapi.com/api/location/20"),
        image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
        episode: ["https://rickandmortyapi.com/api/episode/1"],
        url: "https://rickandmortyapi.com/api/character/1",
        created: Date()
    )

    static let mock2: Character = Character(
        id: 2,
        name: TestData.Character2.name,
        status: "Alive",
        species: "Human",
        type: "",
        gender: "Male",
        origin: LocationReference(name: "Earth", url: "https://rickandmortyapi.com/api/location/1"),
        location: LocationReference(name: "Earth", url: "https://rickandmortyapi.com/api/location/20"),
        image: "https://rickandmortyapi.com/api/character/avatar/2.jpeg",
        episode: [ "https://rickandmortyapi.com/api/episode/1"],
        url: "https://rickandmortyapi.com/api/character/2",
        created: Date()
    )
}
