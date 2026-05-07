//
//  CatBreed.swift
//  CatFacts
//
//  Created by Nia Mitchell on 4/27/26.
//

import Foundation



struct CatBreed: Codable, Identifiable{
    
    let id = UUID().uuidString
    
    var breed = ""
    var country = ""
    var origin = ""
    var coat = ""
    var pattern = ""
    
    enum CodingKeys: CodingKey {
        case breed, country, origin, coat, pattern
    }
}

