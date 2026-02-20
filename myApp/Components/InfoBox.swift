//
//  InfoBox.swift
//  myApp
//
//  Created by Lara on 16.02.2026..
//
import SwiftUI

struct InfoBox<Content: View>: View {
    
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        VStack {
            content
        }
        .background(RoundedRectangle(cornerRadius: 24)
            .fill(.blue).opacity(0.15))
        .overlay(RoundedRectangle(cornerRadius: 24)
            .strokeBorder(.blue, lineWidth: 1))
    }
        
}

#Preview {
    InfoBox(content: {
        Text("This is an infobox! Here you can add any information you want.")
    })
}
