//
//  EpisodeResponse+Mock.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

extension EpisodeResponse {
    static let mock = EpisodeResponse(
        info: Info(
            count: 51,
            pages: 3,
            next: "https://rickandmortyapi.com/api/episode?page=2",
            prev: nil
        ),
        results: [
            Episode.mock1,
            Episode.mock2
        ]
    )
}
