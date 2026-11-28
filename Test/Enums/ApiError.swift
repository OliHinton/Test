//
//  ApiError.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import Foundation

enum ApiError: LocalizedError {
    case invalidUrl
    case httpStatus(statusCode: Int)
    case invalidResponse
    case decodingFailed(DecodingError)
    case networkError(Error)
    case noResults
    case unauthorized
    
    var errorDescription: String? {
        switch self {
        case .invalidUrl:
            return "Invalid URL, Please try again."
        case .httpStatus(let code):
            return "Server error \((code)). Please try again later."
        case .invalidResponse:
            return "Invalid server response."
        case .decodingFailed:
            return "Failed to parse users data"
        case .networkError(let error):
            if let urlError = error as? URLError, urlError.code == .notConnectedToInternet  {
                return "No Internet connection, Please try again later."
            }
            return "Network error occured. Please try again."
            
        case .noResults:
            return "No users found."
        case .unauthorized:
            return "Invalid API key."
        }
    }
}
