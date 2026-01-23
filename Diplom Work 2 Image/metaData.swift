//
//  ClassImage.swift
//  Diplom Work 2 Image
//
//  Created by Apple on 21.01.26.
//

import UIKit

final class metaData: Codable {
    var image: String
    var text: String
    var like: Bool
    
    init(image: String, text: String, like: Bool) {
        self.image = image
        self.text = text
        self.like = like
    }
}
