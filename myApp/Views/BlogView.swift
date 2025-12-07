//
//  BlogView.swift
//  myApp
//
//  Created by Lara on 20.10.2025..
//
import SwiftUI

struct BlogView: View {
    var body: some View {
        ScrollView {
            ForEach(0..<5, id: \.self) { index in
                BlogViewRow()
            }
            .padding()
        }
    }
    
}

struct BlogViewRow: View {
    var body: some View {
        VStack {
            Divider()
            HStack {
                Text("Wellness").font(.title)
                Spacer()
                Button(action: {}) {
                    Text("See all")
                        .font(.headline)
                }
            }
            ScrollView(.horizontal){
                LazyHStack{
                    ForEach(0..<10, id: \.self) {index in
                        CardView(header: {}, content: {
                            HStack(alignment: .top){
                                RoundedRectangle(cornerRadius: 8).fill(Color.accentColor).frame(width: 100, height: 100)
                                Spacer()
                                RoundedRectangle(cornerRadius: 8).fill(Color.accentColor)
                            }
                            
                        })
                    }
                }
            }
        }
    }
}

#Preview {
    BlogView()
}
