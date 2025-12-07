//
//  CardView.swift
//  myApp
//
//  Created by Lara on 20.10.2025..
import SwiftUI

struct CardView<Header: View, Content: View>: View {
    
    let header: Header
    let content: Content
    let showDivider: Bool
    let imageContent: Image?
    
    init(
        @ViewBuilder header: () -> Header,
        @ViewBuilder content: () -> Content,
        imageContent: (() -> Image)? = nil,
        showDivider: Bool = false
    ) {
        self.header = header()
        self.content = content()
        self.imageContent = imageContent?()
        self.showDivider = showDivider
    }
    
    var body: some View {
        HStack(alignment: .top) {
            
            VStack(alignment: .leading) {
                    
                header
                showDivider ? Divider() : nil
                content
                    
            }
        
            if let imageContent = imageContent {
                Spacer()
                imageContent
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
            }
            
        }
        .background(.white)
        .foregroundStyle(.black)
        .border(.neutral200, width: 1)
        .cornerRadius(20)
//        .shadow(color: Color.accentColor.opacity(0.7), radius: 10, x: 0, y: 5)
    }
    
}

#Preview {
    CardView(header: {
        HStack {
            Text("Card Header")
                .font(.title)
                .fontWeight(.bold)
            Spacer()
        }
        .padding()
        .background(Color.accentColor)
    }, content: {
        VStack {
            Text("Content goes here")
            Text("Content goes here")
        }
        .padding()
    })
}
