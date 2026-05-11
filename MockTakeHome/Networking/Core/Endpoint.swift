//
//  Endpoint.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//


import Foundation

protocol Endpoint {
    var method: HTTPMethod { get }
    var scheme: String { get }
    var host: String { get }
    var path: String { get }
    var headers: [Header]? { get }
    var queryItems: [URLQueryItem]? { get }
    var body: Encodable? { get }

    var encoder: JSONEncoder? { get }

    func asURLRequest() throws -> URLRequest
}

extension Endpoint {
    var encoder: JSONEncoder? {
        guard let _ = body else {
            return nil
        }
        return JSONEncoder()
    }

    func asURLRequest() throws -> URLRequest {
        /// URL
        var urlComponents = URLComponents()
        urlComponents.scheme = scheme
        urlComponents.host = host
        urlComponents.path = path
        urlComponents.queryItems = queryItems

        guard let url = urlComponents.url else {
            throw NetworkError.invalidURL
        }
        var request = URLRequest(url: url)

        /// Method
        request.httpMethod = method.rawValue

        /// Headers
        let headers: [String: String]? = headers?.reduce(into: [String: String](), { result, header in
            result[header.field] = header.value
        })
        request.allHTTPHeaderFields = headers

        /// Body
        if let body = body,
           let encoder = encoder {
            do {
                try request.httpBody = encoder.encode(body)
            } catch {
                throw NetworkError.encoding
            }
        }

        return request
    }
}
