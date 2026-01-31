//
//  extensions UserDefaults.swift
//  Diplom Work 2 Image
//
//  Created by Apple on 21.01.26.
//
import UIKit

extension UserDefaults {
    func set<T: Encodable>(encodable: T?, for key: String){
        if let data = try? JSONEncoder().encode(encodable){
            set(data, forKey: key)
        }
    }
    
    func get<T: Decodable>(decodableType: T.Type, for key: String) -> T?{
        guard let data = data(forKey: key) else {return nil}
        return try? JSONDecoder().decode(decodableType, from: data)
    }
}

