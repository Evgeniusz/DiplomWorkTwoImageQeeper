//
//  ImageCellConfigure.swift
//  Diplom Work 2 Image
//
//  Created by Apple on 17.01.26.
//

import UIKit
import SnapKit

final class ImageCellConfigure: UICollectionViewCell {
    
    static var identifier: String {"\(Self.self)"}
    
    private let userImageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFill
        view.clipsToBounds = true
        return view
    }()
    
    override init (frame: CGRect) {
        super.init(frame: frame)
        configureView()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        userImageView.image = nil
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureView(){
        contentView.addSubview(userImageView)
        userImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    func configureImage(with image: UIImage) {
        userImageView.image = image
    }
}
