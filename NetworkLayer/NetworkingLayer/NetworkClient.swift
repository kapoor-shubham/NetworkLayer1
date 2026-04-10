//
//  NetworkClient.swift
//  NetworkLayer
//
//  Created by Shubham on 10/04/26.
//
 
import Foundation

struct Constants {
    static let baseURL = "https://imdb.iamidiotareyoutoo.com"
}

final class NetworkClient {
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func buildURLRequest(_ apiRequest: any APIRequest, baseURL: URL? = URL(string: Constants.baseURL)) throws -> URLRequest {
        guard let baseURL else { fatalError("Base URL is missing") }
        let url = baseURL.appendingPathComponent(apiRequest.path)
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = apiRequest.method.rawValue
        apiRequest.headers.forEach { key, value in
            urlRequest.setValue(value, forHTTPHeaderField: key)
        }
        urlRequest.httpBody = apiRequest.body
        return urlRequest
    }
    
    func validateAPIResponse(response: URLResponse) throws {
        guard let http = response as? HTTPURLResponse else { return }

        switch http.statusCode {
        case 200...299: return
        case 401: throw NetworkError.unauthorized
        case 500...599: throw NetworkError.serverError(http.statusCode)
        default: throw NetworkError.serverError(http.statusCode)
        }
    }
    
    func send<T: APIRequest>(_ apiRequest: T) async throws -> T.Response {
        do {
            let urlRequest = try buildURLRequest(apiRequest)
            let (data, response) = try await session.data(for: urlRequest)
            try validateAPIResponse(response: response)
            return try JSONDecoder().decode(T.Response.self, from: data)
        } catch NetworkError.unauthorized {
            _ = try await AutAuthManager().refreshToken()
            return try await send(apiRequest)
        }
    }
    
    func fetchData<T: APIRequest>(_ request: T, retries: Int = 3) async throws -> T.Response {
        var attempts = 0

        while attempts < retries {
            do {
                return try await send(request)
            } catch {
                attempts += 1
                if attempts == retries { throw error }
            }
        }

        throw NetworkError.serverError(500)
    }
}
