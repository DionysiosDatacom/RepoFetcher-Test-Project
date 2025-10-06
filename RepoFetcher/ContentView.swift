//
//  ContentView.swift
//  RepoFetcher
//
//  Created by Dionysios Bitros on 07/10/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = RepoViewModel()

    var body: some View {
        NavigationView {
            VStack {
                // Input Section
                HStack {
                    TextField("Enter GitHub Username", text: $viewModel.username)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .autocapitalization(.none)
                        .accessibilityIdentifier("username_textfield")

                    Button(action: {
                        Task { await viewModel.fetchRepos() }
                    }) {
                        Image(systemName: "magnifyingglass.circle.fill")
                            .font(.title)
                    }
                    .accessibilityIdentifier("fetch_button")
                }
                .padding()

                // Status Section
                if viewModel.isLoading {
                    ProgressView("Fetching Repos...")
                } else if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage).foregroundColor(.red)
                }

                // Results List
                List(viewModel.repos) { repo in
                    VStack(alignment: .leading) {
                        Text(repo.name).font(.headline)
                        Text(repo.description ?? "No description").foregroundColor(.gray)
                    }
                }
                .navigationTitle("GitHub Repos")
            }
        }
    }
}

#Preview {
    ContentView()
}
