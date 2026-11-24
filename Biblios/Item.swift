//
//  Item.swift
//  Biblios
//
//  Created by Ariadna Georgina Gómez Robledo on 23/11/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
