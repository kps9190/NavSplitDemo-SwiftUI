//
//  IconCategory.swift
//  NavSplitDemo
//
//  Created by ming on 11/29/26.
//

import Foundation

struct IconCategory: Identifiable, Hashable {
    let id = UUID()
    var categoryName: String
    var images: [String]
}


