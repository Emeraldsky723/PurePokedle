//
//  RulesView.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/14/26.
//

import SwiftUI

struct RulesView: View {
    var body: some View {
        VStack{
            ZStack{
                Text("Pokedle Rules")
                    .font(.custom("Pokemon Solid", size: 48))
                    .foregroundStyle(.yellow)
                Text("Pokedle Rules")
                    .font(.custom("Pokemon Hollow", size: 48))
                    .foregroundStyle(.blue)
            }
            Text("In Pokedle, you are trying to guess a name of a Pokemon. There will be 12 boxes for 12 characters of the name, as the longest Pokemon name is 12 characters. When you make a guess, the different letters will turn green if they are in the correct spot, yellow if they are in the name but in the wrong spot, or gray if they aren not in the name. What happens if the Pokemon's name isn't 12 characters long? The blank spaces after the name you guess will turn green if there is meant to be nothing there! Or, gray if there is meant to be something there. You get six tries, good luck!")
                .font(.title2)
        }
        .frame(maxWidth: .greatestFiniteMagnitude, maxHeight: .greatestFiniteMagnitude)
        .padding()
        .background(.rotom)
        
    }
}

#Preview {
    RulesView()
}
