//
//  NetworkError.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//


import Foundation

enum NetworkError: LocalizedError {
    /// Before request
    case invalidURL
    case encoding
    /// After request
    case noResponse
    case invalidStatusCode(Int)
}
