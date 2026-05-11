//
//  URLSession.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//

import Foundation

let validStatus = 200...299

protocol URLSessionType: Sendable {
    func httpData(from: URL) async throws -> Data
    func httpData(from: URLRequest) async throws -> Data
}

extension URLSession: URLSessionType {
    func httpData(from url: URL) async throws -> Data {
        guard let (data, response) = try await self.data(from: url, delegate: nil) as? (Data, HTTPURLResponse) else {
            throw NetworkError.noResponse
        }
        guard validStatus.contains(response.statusCode) else {
            throw NetworkError.invalidStatusCode(response.statusCode)
        }
        return data
    }

    func httpData(from urlRequest: URLRequest) async throws -> Data {
        guard let (data, response) = try await self.data(for: urlRequest) as? (Data, HTTPURLResponse) else {
            throw NetworkError.noResponse
        }
        guard validStatus.contains(response.statusCode) else {
            throw NetworkError.invalidStatusCode(response.statusCode)
        }
        return data
    }
}
