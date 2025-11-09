//
//  ContentView.swift
//  wheather-application-swiftUI
//
//  Created by S Sulakshana on 2025-09-07.
//

import SwiftUI

struct ContentView: View {
    
    @State private var isNight = true
    
    var body: some View {
        ZStack{
            BackgroundView(isNight: $isNight)
            VStack {
                CityTextView(cityName: "Cupertino, CA")
                MainWeatherStatusView(imageName: isNight ? "moon.stars.fill" :"cloud.sun.rain.fill", temrature: 73)
                Spacer()
                WeekDaysView()
                Spacer()
                Button {
                    isNight.toggle()
                    print("tapped")
                } label: {
                    WeatherButtonView(
                        title: "Change Day Time",
                        textColor: .blue,
                        backgroundColor: .white)
                }
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}

struct WeatherdayView: View {
    
    var dayOfWeek: String
    var imageName: String
    var temperature: Int
    
    var body: some View {
        VStack {
            Text(dayOfWeek)
                .font(.system(size: 16, weight: .medium, design: .default))
                .foregroundColor(.white)
            Image(systemName: imageName)
                .symbolRenderingMode(.multicolor)
                .resizable()
//                .foregroundStyle(.mint, .orange, .green)
                .aspectRatio(contentMode: .fit)
                .frame(width: 40, height: 40)
            Text("\(temperature)°")
                .font(.system(size: 16, weight: .medium, design: .default))
                .foregroundColor(.white)
        }
    }
}

struct BackgroundView: View {
    
    @Binding var isNight: Bool
    
    var body: some View {
//        LinearGradient(gradient: Gradient(colors: [isNight ? .black : .blue, isNight ? .gray : .white]), startPoint: .topLeading, endPoint:.bottomTrailing)
//            .ignoresSafeArea()
        
        ContainerRelativeShape()
            .fill(isNight ? Color.gray.gradient : Color.blue.gradient)
            .ignoresSafeArea()
    }
}

struct CityTextView: View {
    var cityName:String
    var body: some View {
        Text(cityName)
            .font(.system(size: 32, weight: .medium, design: .default))
            .foregroundColor(.white)
            .padding()
    }
}

struct MainWeatherStatusView: View {
    
    var imageName: String
    var temrature: Int
    
    var body: some View {
        VStack{
            Image(systemName: imageName)
                .symbolRenderingMode(.multicolor)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 180, height: 180)
            
            Text("\(temrature)°")
                .font(.system(size: 70, weight: .medium))
                .foregroundStyle(.white)
        }
    }
}

struct WeekDaysView: View {
    var body: some View {
        HStack(spacing: 20) {
            WeatherdayView(dayOfWeek: "TUE", imageName: "cloud.sun.rain.fill", temperature: 76)
            WeatherdayView(dayOfWeek: "WED", imageName: "cloud.bolt.rain.fill", temperature: 28)
            WeatherdayView(dayOfWeek: "THI", imageName: "sun.max.fill", temperature: 56)
            WeatherdayView(dayOfWeek: "FRI", imageName: "cloud.bolt.rain.fill", temperature: 33)
            WeatherdayView(dayOfWeek: "SAT", imageName: "sun.min.fill", temperature: 58)
        }
    }
}
