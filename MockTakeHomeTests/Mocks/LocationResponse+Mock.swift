//
//  LocationResponse+Mock.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

extension LocationResponse {
    static let mock = LocationResponse(
        info: Info(
            count: 126,
            pages: 7,
            next: "https://rickandmortyapi.com/api/location?page=2",
            prev: nil
        ),
        results: [
            Location.mock1,
            Location.mock2
        ]
    )
}
