//
//  Enums.swift
//  picker colors
//
//  Created by Chris Wu on 1/21/26.
//

import SwiftUI

enum Choices : String, CaseIterable, Identifiable {
    case wind, humidity, forcedWind, forcedHumidity
    
    static var usePrimary : [Choices] {
        [.wind, .humidity]
    }
    
    static var forceWhite : [Choices] {
        [.forcedWind, .forcedHumidity]
    }

    var symbol : String {
        switch self {
            case .wind:
                return "wind"
            case .forcedWind:
                return Choices.wind.symbol
            case .humidity:
                return "humidity"
            case .forcedHumidity:
                return Choices.humidity.symbol
        }
    }
    
    var primaryColor: Color {
        switch self {
            case .wind:
                return .primary
            case .forcedWind:
                return .white
            case .humidity:
                return .blue
            case .forcedHumidity:
                return Choices.humidity.primaryColor
        }
    }
    
    var secondaryColor: Color {
        switch self {
            case .wind:
                return .primary
            case .forcedWind:
                return .white
            case .humidity:
                return .primary
            case .forcedHumidity:
                return .white
        }
    }
    
    var id : String {
        self.rawValue
    }
}
