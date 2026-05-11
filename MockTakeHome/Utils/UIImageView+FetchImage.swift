//
//  UIImageView+FetchImage.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 18/02/2026.
//

import UIKit

extension UIImageView {

    @MainActor
    func fetchImage(with urlString: String?, placeholder: UIImage? = nil) async {
        self.image = placeholder

        guard let urlString, let url = URL(string: urlString) else { return }

        if let (data, _) = try? await URLSession.shared.data(from: url),
           let downloadedImage = UIImage(data: data) {
            self.image = downloadedImage
        }
    }
}
