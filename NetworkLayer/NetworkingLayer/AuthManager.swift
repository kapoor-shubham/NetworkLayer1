//
//  AuthManager.swift
//  NetworkLayer
//
//  Created by Shubham on 10/04/26.
//

actor AutAuthManager {
    private var token: String?
    
    func validateToken() async throws -> String {
        if isExpired(token) {
            token = try await refreshToken()
        }
        return token!
    }
    
    private func isExpired(_ token: String?) -> Bool {
        return true
    }
    
    func refreshToken() async throws -> String {
        return "new_token"
    }
}
