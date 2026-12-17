//
//  ContentView.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/7/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
   
    
    
    @Environment(\.modelContext) var context
    
    @Query var previousGames: [gameSaverClass]
    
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
                
                Image("pokeball")
                    .resizable()
                    .frame(maxWidth: 200, maxHeight: 200)
                
               // Spacer()
                NavigationLink{
                    GameView(games: previousGames)
                }
                label:{
                    ZStack{
                        Text("Start a Game")
                            .font(.custom("Pokemon Solid", size: 48))
                            .foregroundStyle(.yellow)
                            .background(.blue)
                        Text("Start a Game")
                            .font(.custom("Pokemon Hollow", size: 48))
                            .foregroundStyle(.black)
                    }
                }
                .frame(maxWidth: .greatestFiniteMagnitude, maxHeight: 100)
                .background(.blue)
                .clipShape(RoundedRectangle(cornerRadius: 20))

                
                //Spacer()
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
