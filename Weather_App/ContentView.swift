//
//  ContentView.swift
//  Weather_App
//
//  Created by Varsha Jagadeesh on 2/20/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            LinearGradient(
                colors: [
                    Color.blue,
                    Color.blue.opacity(0.1)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            VStack{
                TopView()
                Spacer(minLength: 40)
                HourlyForecastView()
                DailyForeCastView()
                
                
            }
        }
    }
}
            
            
            
struct TopView: View{
                var location: String = "Chapel Hill"
                var main_temp: Int = 60
                var weather: String = "Sunny"
                var high: Int = 61
                var low: Int = 47
                
                var body: some View {
                    VStack{
                        Text("\(location)").font(.largeTitle).foregroundStyle(Color.white)
                        Text("\(main_temp)°").font(.system(size: 90, weight: .thin)).foregroundStyle(Color.white)
                        Text("\(weather)").font(.title3).foregroundStyle(Color.white).opacity(0.75)
                        Text("H:\(high)° L:\(low)°").font(.subheadline).foregroundStyle(Color.white)
                        
                        
                    }
                }
            }
            
            struct HourlyForecastView : View {
                var body: some View {
                    VStack(alignment: .leading){
                        HStack(alignment: .top, spacing: 6){
                            Image(systemName: "clock").foregroundStyle(Color.white)
                            Text ("HOURLY FORECAST").font(.subheadline).foregroundStyle(Color.white)
                            
                            
                        }.padding(.horizontal, 8)
                        HourlyForecastRows()
                    }.padding(20).background(RoundedRectangle(cornerRadius: 20).foregroundStyle(.blue.opacity(0.6)).padding(.horizontal)).frame(width: 400).padding(4)
                }
                
            }
            
            struct HourData: Identifiable {
                let id = UUID()
                let hour: String
                let icon: String
                let temperature: Int
                let color: Color
            }
            
            struct HourlyForecastRows: View {
                
                var hourlyData: [HourData] = [
                    HourData(hour: "Now" , icon: "sun.max.fill" , temperature:60, color: .yellow),
                    HourData(hour: "1PM" , icon: "sun.max.fill" , temperature:61, color: .yellow),
                    HourData(hour: "2PM" , icon: "sun.max.fill" , temperature:57,color: .yellow),
                    HourData(hour: "3PM" , icon: "sun.max.fill" , temperature:53, color: .yellow),
                    HourData(hour: "4PM" , icon: "sun.max.fill" , temperature:51, color: .yellow),
                    HourData(hour: "4:49" , icon: "sunset.fill" , temperature:50, color: .yellow)
                ]
                
                
                var body: some View {
                    
                    ScrollView(.horizontal) {
                        HStack(spacing: 18){
                            ForEach(hourlyData) { item in
                                VStack{
                                    Text("\(item.hour)") .font(.caption).foregroundStyle(Color.white)
                                    Image(systemName: item.icon )
                                        .font(.system(size: 32)).foregroundStyle(item.color)
                                    Text("\(item.temperature)°") .font(.caption).foregroundStyle(Color.white)
                                    
                                    
                                }
                            }.padding(.horizontal, 4)
                        }
                    }
                }
            }
            
            struct DailyForeCastView: View {
                var body: some View {
                    VStack(alignment: .leading){
                        HStack(alignment: .top, spacing: 6){
                            Image(systemName: "calendar").foregroundStyle(Color.white)
                            Text ("10-DAY FORECAST").font(.subheadline).foregroundStyle(Color.white)
                        }.padding(.horizontal)
                        DailyForeCastRows()
                        Spacer()
                    }.padding(20).background(RoundedRectangle(cornerRadius: 20).fill(LinearGradient(
                        colors: [
                            Color.blue.opacity(0.6),
                            Color.blue.opacity(0.3)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    ).padding(.horizontal)).frame(width: 400).frame(maxHeight: .infinity).padding(.horizontal)
                }
            }
            
            struct DailyData: Identifiable {
                let id = UUID()
                let day: String
                let icon: String
                let high: Int
                let low: Int
                let color: Color
            }
            
            struct DailyForeCastRows: View {
                
                var dailyData: [DailyData] = [
                    DailyData(day: "Today", icon: "sun.max.fill", high: 70, low: 54, color: .yellow),
                    DailyData(day: "Mon", icon: "sun.max.fill", high: 57, low: 45, color: .yellow),
                    DailyData(day: "Tues", icon: "sun.max.fill", high: 55, low: 33, color: .yellow),
                    DailyData(day: "Wed", icon: "cloud.fill", high: 45, low: 33, color: .white),
                    DailyData(day: "Thus", icon: "sun.max.fill", high: 32, low: 28, color: .yellow),
                    DailyData(day: "Fri", icon: "cloud.fill", high: 33, low: 35, color: .white),
                    DailyData(day: "Sat", icon: "snowflake", high: 30, low: 23, color: .white),
                    DailyData(day: "Sun", icon: "snowflake", high: 29, low: 21, color: .white),
                    DailyData(day: "Mon", icon: "cloud.fill", high: 43, low: 31, color: .white),
                    DailyData(day: "Tue", icon: "cloud.fill", high: 53, low: 40, color: .white),
                ]
                
                var body: some View {
                    VStack(alignment: .leading){
                        ScrollView(.vertical) {
                            ForEach(dailyData) {item in
                                HStack{
                                    Text("\(item.day)") .bold().font(.footnote).foregroundStyle(Color.white).frame(width: 40, alignment: .leading)
                            Spacer()
                                    Image(systemName: item.icon )
                                        .font(.system(size: 25)).foregroundStyle(item.color).frame(width: 50, alignment: .leading)
                                    Spacer()
                                    Text("\(item.low)°").font(.footnote).foregroundStyle(Color.white)
                                    
                                    ZStack{  Capsule().fill(Color.blue.opacity(0.3)).frame(width: 100, height: 4)
                                
                                        Capsule().fill(Color.cyan.opacity(0.9)).frame(width: 50, height: 4)
                                        
                                    };
                                    
                                    Text("\(item.high)°") .font(.footnote).foregroundStyle(Color.white)
                                    
                                }.frame(maxWidth: .infinity, alignment: .leading).padding(.horizontal, 20)
                            }
                        }
                    }
                }
            }
    

               
    #Preview {
                   ContentView()
                   
               }
               
           
