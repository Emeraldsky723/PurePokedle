//
//  ContentView.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/7/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack{
            VStack{
                ZStack{
                    Text("Pokedle")
                        .font(.custom("Pokemon Solid", size: 75))
                        .foregroundStyle(.yellow)
                    
                    Text("Pokedle")
                        .font(.custom("Pokemon Hollow", size: 75))
                        .bold()
                        .foregroundStyle(.blue)
                }

                Spacer()
                NavigationLink{
                    GameView()
                }
                label:{
                    Text("Start a Game")
                        .font(.custom("Pokemon Solid", size: 48))
                }
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
            .background(.rotom)
        }
        
    }
 
}

#Preview {
    ContentView()
}
