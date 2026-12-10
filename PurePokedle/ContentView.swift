//
//  ContentView.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/7/26.
//

import SwiftUI


struct ContentView: View {
    
    @State var text = ""
    @State var text2 = ""
    @State var text3 = ""
    @State var text4 = ""
    @State var text5 = ""
    @State var text6 = ""
    
    @State var counter = 0
    
    
    @State var stay = false
 
    @State var stay1 = true
    @State var stay2 = true
    @State var stay3 = true
    @State var stay4 = true
    @State var stay5 = true
    
    var pokemon = PokemonClass()

   @State var pokemonName = ""
  
    
    
    @FocusState var box1
    @FocusState var box2
    @FocusState var box3
    @FocusState var box4
    @FocusState var box5
    @FocusState var box6
    
    
    @FocusState private var focusedField
    
    
    
    
    var body: some View {
        VStack {
          
            //// FIRST ONE
            TextField(text, text: $text)
                .onSubmit {
                    counter = counter + 1
                   
                   
                    
           stay = true
                    stay1 = false
                   
                    
                    
                    
           box2 = true
                    
                    
                    
                    
                    
                  
                   
                    
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($focusedField)
               // .disabled(stay)
               
// FIRST ONE
            
            TextField("", text: $text2)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay1 = true
                    stay2 = false
                    
                }
                .frame(width: 370, height: 100)
                .background(.red)
                //.disabled(stay1)
                .focused($focusedField)
            
            TextField("", text: $text3)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay2 = true
                    stay3 = false
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($box3)
                .disabled(stay2)
               
            
            TextField("", text: $text4)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay3 = true
          
                    stay4 = false
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($box4)
                .disabled(stay3)
               
            
        
            TextField("", text: $text5)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay4 = true
                    stay5 = false
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($box5)
                .disabled(stay4)
            
            TextField("", text: $text6)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay5 = true
            
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($box6)
                .disabled(stay5)
            
            
            
            
            
        }
        .onAppear(){
         pokemon.grabPokemon()
            pokemonName = pokemon.name
             print(pokemonName) 
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
    }
    
}
#Preview {
    ContentView()
}
