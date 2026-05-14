//
//  HomeView.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 13/05/2026.
//

import SwiftUI

struct HomeView: View {
    @Bindable var viewModel: HomeViewModel

    var body: some View {
        VStack(alignment: .center, spacing: 32) {
            filter

            list

            pagination
        }
        .scrollIndicators(.visible)
        .padding(35)
        .onAppear {
            Task { await viewModel.fetchAllInitialPages() }
        }
        .overlay {
            if viewModel.isLoading {
                ProgressView()
            }
        }
        .alert(isPresented: $viewModel.isErrorAlertPresented, error: viewModel.error) {
            if viewModel.error == .fetchInitialPages {
                Button("Retry") {
                    Task { await viewModel.fetchAllInitialPages() }
                }
            }
        }
        .navigationTitle("Rick and Morty Explorer")
        .navigationBarTitleDisplayMode(.inline)
    }

    var filter: some View {
        Picker("Filter", selection: $viewModel.selectedFilter) {
            ForEach(HomeSection.allCases, id: \.self) { section in
                Text(section.title).tag(section)
            }
        }
        .pickerStyle(.segmented)
        .accessibilityIdentifier(AccessibilityIdentifiers.Home.filter())
    }

    var list: some View {
        List(viewModel.currentItems, id: \.self) { item in
            Button {
                viewModel.selectItem(item)
            } label: {
                HStack {
                    Text(item.title)
                        .font(.subheadline)

                    Spacer()

                    Image(systemName: "chevron.right")
                        .foregroundStyle(.secondary)
                }
            }
            .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
        .accessibilityIdentifier(AccessibilityIdentifiers.Home.list())
        .overlay(alignment: .bottom) {
            LinearGradient(colors: [.clear, Color(.systemBackground)],
                           startPoint: .top,
                           endPoint: .bottom)
                .frame(height: 100)
        }
    }

    var pagination: some View {
        HStack {
            Button {
                Task { await viewModel.fetchPreviousPage() }
            } label: {
                Text("Previous")
                    .frame(width: 90, height: 40)
            }
            .disabled(!viewModel.isPreviousPageEnabled)
            .buttonStyle(.bordered)
            .accessibilityIdentifier(AccessibilityIdentifiers.Home.previousButton())

            Spacer()

            Button {
                Task { await viewModel.fetchNextPage() }
            } label: {
                Text("Next")
                    .frame(width: 90, height: 40)
            }
            .disabled(!viewModel.isNextPageEnabled)
            .buttonStyle(.bordered)
            .accessibilityIdentifier(AccessibilityIdentifiers.Home.nextButton())
        }
        .padding(.horizontal, 10)
    }
}

#Preview {
    HomeView(viewModel: HomeViewModel(router: MockRouter(), rickMortyService: MockRickMortyService()))
}

#Preview("Error") {
    let viewModel = HomeViewModel(router: MockRouter(), rickMortyService: MockRickMortyService())
    viewModel.error = .fetchNextPage
    viewModel.isErrorAlertPresented = true
    return HomeView(viewModel: viewModel)
}
