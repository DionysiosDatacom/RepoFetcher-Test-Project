//
//  Repo.swift
//  RepoFetcher
//
//  Created by Dionysios Bitros on 07/10/2025.
//


import Foundation

// Represents a single GitHub repository.
// Codable for JSON decoding, Identifiable for SwiftUI Lists.
struct Repo: Codable, Identifiable {
    let id: Int
    let name: String
    let description: String?
    let htmlURL: String
    
    enum CodingKeys: String, CodingKey {
        case id, name, description
        case htmlURL = "html_url"
    }
}