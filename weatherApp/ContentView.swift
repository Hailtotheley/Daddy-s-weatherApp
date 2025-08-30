//
//  ContentView.swift
//  weatherApp
//
//  Created by Eugene Tan on 21/5/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .lightBlue],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()
            VStack{
                Text("Cupertino, CA")
                    .foregroundColor(.white)
                    .font(.system(size: 32))
                    .padding()
                    .border(.black)
                Text("Text padded by 10 points on each edge.")
                    .padding(10)
                    .border(.red)
                Text("Unpadded text for comparison")
                    .border(.yellow)
                ///             .padding(10)
                ///             .border(.gray)
                ///         Text("Unpadded text for comparison.")
                ///             .border(.yellow)
              
                
                VStack (spacing:-10){
                    Image(systemName: "cloud.sun.fill")
                        .renderingMode(.original)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 180, height: 180, alignment: .center)
                    
                    Text("35°C")
                        .font(.system(size: 70, weight: .medium))
                        .foregroundColor(.white)
                     
                        }
                .padding(.bottom, 40)
                
                HStack (spacing:15){
                    WeatherDayView(dayOfWeek: "TUE", imageName: "cloud.sun.fill", temperature: 28)
                    WeatherDayView(dayOfWeek: "WED", imageName: "sun.max.fill", temperature: 33)
                    WeatherDayView(dayOfWeek: "THUR", imageName: "cloud.sun.rain.fill", temperature: 25)
                    WeatherDayView(dayOfWeek: "FRI", imageName: "cloud.bolt.rain.fill", temperature: 23)
                    WeatherDayView(dayOfWeek: "SAT", imageName: "cloud.heavyrain.fill", temperature: 23)
                
                    }
                
                Spacer()
                
                Button {
                    print ("tapped")
                }label: {
                    Text ("Change Day Time")
                        .frame(width: 200, height: 50)
                        .background (Color.white)
                        .font(.system(size: 20, weight: .bold, design: .default))
                        .cornerRadius(10)
                }
                Spacer()
                }
            }
           
            
        }
    }


#Preview {
    ContentView()
}

struct WeatherDayView: View {
    var dayOfWeek: String
    var imageName: String
    var temperature: Int
    
    var body: some View {
        VStack{
            Text(dayOfWeek)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.white)
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 40, height: 40, alignment: .center)
            Text("\(temperature)°C")
                .font(.system(size: 28, weight: .medium))
                .foregroundColor(.white)
        }
    }
}
