//
//  NetworkErrors.swift
//  NetworkLayer
//
//  Created by Shubham on 10/04/26.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case decodingFailed
    case serverError(Int)
    case unauthorized
    case noInternet
}
