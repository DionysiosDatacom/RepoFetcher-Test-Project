//
//  RepoViewModel.swift
//  RepoFetcher
//
//  Created by Dionysios Bitros on 07/10/2025.
//


import Foundation
import SwiftUI

// Manages the app's state and logic.
@MainActor
class RepoViewModel: ObservableObject {
    
    @Published var repos: [Repo] = []
    @Published var username: String = "apple" // Default username
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    // Fetches repositories using modern async/await.
    func fetchRepos() async {
        guard !username.isEmpty else {
            errorMessage = "Username cannot be empty."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        guard let url = URL(string: "https://api.github.com/users/\(username)/repos?sort=updated") else {
            errorMessage = "Invalid URL."
            isLoading = false
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            self.repos = try JSONDecoder().decode([Repo].self, from: data)
        } catch {
            self.errorMessage = "Failed to fetch repos: \(error.localizedDescription)"
            self.repos = []
        }
        
        isLoading = false
    }
}
