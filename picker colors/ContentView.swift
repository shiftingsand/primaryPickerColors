//
//  ContentView.swift
//  picker colors
//
//  Created by Chris Wu on 1/21/26.
//

import SwiftUI

// Example of how Segmented Pickers don't use the primary color in dark mode.
// FB21708027
struct ContentView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack {
            HStack {
                ForEach(Choices.usePrimary, id:\.self) { oneCase in
                    ShowSymbol(symbolToUse: oneCase)
                }
            }
            
            ShowPicker(choicesToUse: Choices.usePrimary)
            if colorScheme == .dark {
                ShowPicker(choicesToUse: Choices.forceWhite)
            }
        }
        .padding()
    }
}

struct ShowSymbol : View {
    let symbolToUse : Choices
    
    var body: some View {
        Image(systemName: symbolToUse.symbol)
            .symbolVariant(.fill)
            .symbolRenderingMode(.palette)
            .foregroundStyle(symbolToUse.primaryColor,
                             symbolToUse.secondaryColor)
    }
}

struct ShowPicker : View {
    @State private var pickerChoice = Choices.wind
    
    let choicesToUse : [Choices]
    
    var body: some View {
        Picker("Hello", selection: $pickerChoice) {
            ForEach(choicesToUse, id:\.self) { oneCase in
                ShowSymbol(symbolToUse: oneCase)
                    .tag(oneCase.rawValue)
            }
        }
        .pickerStyle(.segmented)
    }
}

#Preview {
    ContentView()
}
