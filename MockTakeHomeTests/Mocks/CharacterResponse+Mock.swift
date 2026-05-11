//
//  CharacterResponse+Mock.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

extension CharacterResponse {
    static let mockPage1 = CharacterResponse(
        info: Info(
            count: 826,
            pages: 42,
            next: "https://rickandmortyapi.com/api/character/?page=2",
            prev: nil
        ),
        results: [
            Character.mock1,
            Character.mock2
        ]
    )

    static let mockPage2 = CharacterResponse(
        info: Info(
            count: 826,
            pages: 42,
            next: nil,
            prev: "https://rickandmortyapi.com/api/character/?page=1"
        ),
        results: [
            Character.mock2,
            Character.mock1
        ]
    )
}
