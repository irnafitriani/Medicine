//
//  Medicine.swift
//  Medicine
//
//  Created by irna on 26/03/19.
//  Copyright © 2019 irna. All rights reserved.
//

import Foundation

struct Medicine: Decodable {
    let products: [Product]
    let type: [Type]
    let restrictions: [[[String: String]]]
}


struct Product : Decodable {
    let id : Int
    let name : String
}

struct Type: Decodable {
    let id : Int
    let name : String
}
