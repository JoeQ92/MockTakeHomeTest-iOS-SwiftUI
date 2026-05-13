//
//  DetailsView.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/05/2026.
//

import SwiftUI

struct DetailsView: View {

    private let viewModel: DetailsViewModelType

    init(viewModel: DetailsViewModelType) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            characterImage
                .padding(.bottom, 25)

            detailRows

            Spacer()
        }
        .padding(40)
    }

    @ViewBuilder var characterImage: some View {
        if let imageUrl = viewModel.imageUrl {
            AsyncImage(url: imageUrl) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 200)
            } placeholder: {
                ProgressView()
            }
            .frame(maxWidth: .infinity)
        }
    }

    var detailRows: some View {
        ForEach(viewModel.rows) { row in
            HStack(alignment: .top, spacing: 10) {
                Text(row.label)
                    .font(.headline)

                Text(row.value)
                    .font(.subheadline)
            }
        }
    }
}

#Preview {
    DetailsView(viewModel: DetailsViewModel(item: Character.mock1))
}
