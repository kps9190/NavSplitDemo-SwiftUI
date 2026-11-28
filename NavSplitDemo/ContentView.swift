//
//  ContentView.swift
//  NavSplitDemo
//
//  Created by ming on 11/29/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var selectedCategory: IconCategory?
    @State private var selectedImage: String?
    @State private var columnVisibility: NavigationSplitViewVisibility = .all
    
    @State private var categories = [
        IconCategory(categoryName: "폴더", images: [
            "questionmark.folder.ar",
            "questionmark.folder",
            "questionmark.folder.fill.ar",
            "folder.fill.badge.gear",
            "questionmark.folder.fill"
        ]),
        
        IconCategory(categoryName: "원", images: [
            "book.circle",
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
    

    
    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            List(categories, selection: $selectedCategory) {
                category in
                Text(category.categoryName).tag(category)
            }
        } content: {
            if let selectedCategory {
                List(selectedCategory.images, id: \.self,
                     selection: $selectedImage) {
                    image in
                    HStack {
                        Image(systemName: image)
                        Text(image)
                    }.tag(image)
                }
            } else {
                Text("범주를 선택하세요")
            }
        } detail: {
            if let selectedImage {
                Image(systemName: selectedImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .padding()
            } else {
                Text("사진을 선택하세요")
            }
        }
        .navigationSplitViewStyle(.balanced)
    }
}

#Preview {
    ContentView()
}
