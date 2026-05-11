//
//  JSONEncoder.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//

import Foundation

extension JSONDecoder {

    static let `default`: JSONDecoder = {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .iso8601)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        // Use .SSS for three decimal places (milliseconds)
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSX"

        decoder.dateDecodingStrategy = .formatted(formatter)

        return decoder
    }()
}
