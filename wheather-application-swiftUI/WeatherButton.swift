//
//  WeatherButton.swift
//  wheather-application-swiftUI
//
//  Created by S Sulakshana on 2025-09-07.
//


import SwiftUI


struct WeatherButtonView: View {
    var title: String
    var textColor: Color
    var backgroundColor: Color
    
    var body: some View {
        Text(title)
            .frame(width: 200, height: 50)
            .background(backgroundColor)
            .font(.system(size: 20, weight: .bold, design: .default))
            .cornerRadius(10)
    }
}
