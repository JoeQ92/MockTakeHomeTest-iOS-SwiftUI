//
//  HomeCell.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 15/02/2026.
//

import UIKit

final class HomeCell: UICollectionViewCell {
    
    static let reuseIdentifier = "HomeCell"

    private lazy var stackView = makeStackView()
    private lazy var titleLabel = makeTitle()
    private lazy var chevron = makeChevron()

    override init(frame: CGRect) {
        super.init(frame: frame)

        buildUI()
    }

    func configure(with item: HomeCellItemType) {
        titleLabel.text = item.title
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - Build UI
private extension HomeCell {

    func buildUI() {
        prepareSubviewsForAutolayout(stackView)
        stackView.constrainToSuperview(padding: .init(top: 5, left: 0, bottom: 5, right: 0))
    }

    func makeStackView() -> UIStackView {
        let stackView = UIStackView(arrangedSubviews: [titleLabel, chevron])
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.spacing = 16
        return stackView
    }

    func makeTitle() -> UILabel {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .subheadline)
        label.textColor = .label
        return label
    }

    func makeChevron() -> UIImageView {
        let image = UIImage(systemName: "chevron.right")
        let imageView = UIImageView(image: image)
        imageView.widthAnchor.constraint(equalToConstant: 20).isActive = true
        imageView.tintColor = .label
        imageView.contentMode = .scaleAspectFit
        return imageView
    }
}
