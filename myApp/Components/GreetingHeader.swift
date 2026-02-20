//
//  GreetingHeader.swift
//  myApp
//
//  Created by Lara on 18.02.2026..
//

import SwiftUI

// MARK: - Greeting Header

struct GreetingHeader: View {
    let userName: String
    
    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 0..<12:
            return "Good morning"
        case 12..<17:
            return "Good afternoon"
        case 17..<22:
            return "Good evening"
        default:
            return "Hello"
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(greeting)
                .font(.system(size: 16))
                .foregroundColor(.secondary)
            
            Text("Hi, \(userName)")
                .font(.system(size: 32, weight: .bold))
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 8)
        .padding(.top, 8)
        .padding(.bottom, 16)
    }
}

// MARK: - Compact Variant

struct GreetingHeaderCompact: View {
    let userName: String
    
    var body: some View {
        HStack {
            Text("Hi, \(userName)")
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.primary)
            
            Spacer()
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 12)
    }
}

// MARK: - With Avatar Variant

struct GreetingHeaderWithAvatar: View {
    let userName: String
    let userInitials: String
    
    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 0..<12:
            return "Good morning"
        case 12..<17:
            return "Good afternoon"
        case 17..<22:
            return "Good evening"
        default:
            return "Hello"
        }
    }
    
    var body: some View {
        HStack(spacing: 16) {
            // Avatar
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 1.0, green: 0.42, blue: 0.62),
                                Color(red: 0.75, green: 0.42, blue: 0.52)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 48, height: 48)
                
                Text(userInitials)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
            }
            
            // Greeting
            VStack(alignment: .leading, spacing: 4) {
                Text(greeting)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                
                Text("Hi, \(userName)")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.primary)
            }
            
            Spacer()
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 12)
    }
}

// MARK: - Preview

//#Preview("Standard") {
//    VStack {
//        GreetingHeader(userName: "Jane")
//        Spacer()
//    }
//    .background(Color(UIColor.systemGroupedBackground))
//}

//#Preview("Compact") {
//    VStack {
//        GreetingHeaderCompact(userName: "Jane")
//        Spacer()
//    }
//    .background(Color(UIColor.systemGroupedBackground))
//}

//#Preview("With Avatar") {
//    VStack {
//        GreetingHeaderWithAvatar(userName: "Jane", userInitials: "JD")
//        Spacer()
//    }
//    .background(Color(UIColor.systemGroupedBackground))
//}

#Preview("All Variants") {
    ScrollView {
        VStack(spacing: 24) {
            GreetingHeader(userName: "Jane")
            
            Divider()
            
            GreetingHeaderCompact(userName: "Jane")
            
            Divider()
            
            GreetingHeaderWithAvatar(userName: "Jane", userInitials: "JD")
        }
        .padding()
    }
    .background(Color(UIColor.systemGroupedBackground))
}
