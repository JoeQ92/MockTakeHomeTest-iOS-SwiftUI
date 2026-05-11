//
//  DetailRowView.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 18/02/2026.
//

import UIKit

struct DetailRow {
    var label: String
    var value: String
}

final class DetailRowView: UIView {
    private let detailRow: DetailRow
    private lazy var stackView = makeStackView()

    init(detailRow: DetailRow) {
        self.detailRow = detailRow

        super.init(frame: .zero)

        buildUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - Build UI
private extension DetailRowView {

    func buildUI() {
        prepareSubviewsForAutolayout(stackView)
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        stackView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        stackView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor).isActive = true
    }

    func makeStackView() -> UIStackView {
        let stackView = UIStackView(arrangedSubviews: [makeRowPrefix(), makeRowSuffix()])
        stackView.axis = .horizontal
        stackView.spacing = 8
        return stackView
    }

    func makeRowPrefix() -> UILabel {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .headline)
        label.text = detailRow.label
        return label
    }

    func makeRowSuffix() -> UILabel {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .subheadline)
        label.text = detailRow.value
        return label
    }
}
