//
//  ContentView.swift
//  NavSplitDemo
//
//  Created by ming on 11/29/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var categories = [
        IconCategory(categoryName: "폴더", images: [
            "questionmark.folder.ar",
            "questionmark.folder",
            "questionmark.folder.fill.ar",
            "folder.fill.badge.gear",
            "questionmark.folder.fill"
        ]),
        
        IconCategory(categoryName: "원", images: [
            "books.circle",
            "books.vertical.circle",
            "book.circle.fill",
            "book.closed.circle"
        ]),
        
        IconCategory(categoryName: "구름", images: [
            "cloud.rain",
            "cloud",
            "cloud.drizzle.fill",
            "cloud.fill",
            "cloud.drizzle"
        ])
    ]
}

#Preview {
    ContentView()
}
