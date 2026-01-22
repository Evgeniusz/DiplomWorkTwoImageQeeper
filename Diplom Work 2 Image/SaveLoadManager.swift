//
//  SaveLoadManager.swift
//  Diplom Work 2 Image
//
//  Created by Apple on 16.01.26.
//
import UIKit

enum Keys: String {
    case password
    case array
    case arrayMeta
}

final class SaveLoadManager {
    private let defaults = UserDefaults.standard
    //password
    func save(_ text: String){
        defaults.set(text, forKey: Keys.password.rawValue)
    }
    
    func load(for key: Keys) -> String? {
        return defaults.string(forKey: key.rawValue)
    }
    // array UUID
    func saveArrayImagesNames(array: [String]){
        defaults.set(array, forKey: Keys.array.rawValue)
    }
    
    func loadArrayImagesNames(for key: Keys) -> [String]? {
        return defaults.stringArray(forKey: key.rawValue)
    }
    // array ImageObjects
    func saveImage(image: UIImage) -> String? {
        guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {return nil}
        let name = UUID().uuidString
        let fileUrl = directory.appendingPathComponent(name)
        guard let data = image.pngData() else {return nil}
        
        do {
            try? data.write(to: fileUrl)
            return name
        }
    }
    
    func loadImage(name: String) -> UIImage? {
        guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {return nil}
        let fileUrl = directory.appendingPathComponent(name)
        
        return UIImage(contentsOfFile: fileUrl.path)
    }
    //array metaData
    func saveMetaData(_ array: [metaData]){
        UserDefaults.standard.set(encodable: array, for: Keys.arrayMeta.rawValue)
    }
    
    func loadMetaData() -> [metaData]?{
        UserDefaults.standard.get(decodableType: [metaData].self, for: Keys.arrayMeta.rawValue)
    }
}
