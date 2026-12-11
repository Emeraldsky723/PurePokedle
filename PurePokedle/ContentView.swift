//
//  ContentView.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/7/26.
//

import SwiftUI


struct ContentView: View {
    
    
    @State var text: [String] = Array(repeating: "", count: 12)
    @State var textb: [Bool] = [true] + Array(repeating: false, count: 11)
    @State var textf: [Bool] = Array(repeating: false, count: 12)
    @State var text2: [String] = Array(repeating: "", count: 12)
    @State var textb2: [Bool] = Array(repeating: false, count: 12)
    @State var textf2: [Bool] = Array(repeating: false, count: 12)
    @State var text3: [String] = Array(repeating: "", count: 12)
    @State var textb3: [Bool] = Array(repeating: false, count: 12)
    @State var textf3: [Bool] = Array(repeating: false, count: 12)
    @State var text4: [String] = Array(repeating: "", count: 12)
    @State var textb4: [Bool] = Array(repeating: false, count: 12)
    @State var textf4: [Bool] = Array(repeating: false, count: 12)
    @State var text5: [String] = Array(repeating: "", count: 12)
    @State var textb5: [Bool] = Array(repeating: false, count: 12)
    @State var textf5: [Bool] = Array(repeating: false, count: 12)
    @State var text6: [String] = Array(repeating: "", count: 12)
    @State var textb6: [Bool] = Array(repeating: false, count: 12)
    @State var textf6: [Bool] = Array(repeating: false, count: 12)
    @FocusState var focusPos: Int?
    
    @State var counter = 0
    @State var right = false
    @State var done = false
    @State var name: [String] = []
    
    @State var stay = false
    @State var stay1 = true
    @State var stay2 = true
    @State var stay3 = true
    @State var stay4 = true
    @State var stay5 = true
    
    var pokemon = PokemonClass()

   @State var pokemonName = ""
  
    
    
    enum num: Hashable
    {
        case a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,d0,d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,f0,f1,f2,f3,f4,f5,f6,f7,f8,f9,f10,f11
    }
    
    
    
    
    var body: some View {
        VStack {
            HStack{
                ForEach(text.enumerated(), id: \.element)
                {index, texts in TextField("", text: $text[index])
                        .focused($focusPos, equals: index)
                        .onSubmit {
                        }
                        .containerRelativeFrame(.horizontal) {
                            width, _ in width/16
                        }
                        .containerRelativeFrame(.vertical) {
                            height, _ in height/10
                        }
                        .background(.red)
                        .disabled(stay)
                }
            }
            HStack{
                ForEach(text2.enumerated(), id: \.element)
                {index, texts in TextField("", text: $text2[index])
                        .onSubmit {
                            textb2[index] = true
                        }
                        .containerRelativeFrame(.horizontal) {
                            width, _ in width/16
                        }
                        .containerRelativeFrame(.vertical) {
                            height, _ in height/10
                        }
                        .background(.red)
                        .disabled(stay)
                }
            }
            HStack{
                ForEach(text3.enumerated(), id: \.element)
                {index, texts in TextField("", text: $text3[index])
                        .onSubmit {
                            textb3[index] = true
                        }
                        .containerRelativeFrame(.horizontal) {
                            width, _ in width/16
                        }
                        .containerRelativeFrame(.vertical) {
                            height, _ in height/10
                        }
                        .background(.red)
                        .disabled(stay)
                }
            }
            HStack{
                ForEach(text4.enumerated(), id: \.element)
                {index, texts in TextField("", text: $text4[index])
                        .onSubmit {
                            textb4[index] = true
                        }
                        .containerRelativeFrame(.horizontal) {
                            width, _ in width/16
                        }
                        .containerRelativeFrame(.vertical) {
                            height, _ in height/10
                        }
                        .background(.red)
                        .disabled(stay)
                }
            }
            HStack{
                ForEach(text5.enumerated(), id: \.element)
                {index, texts in TextField("", text: $text5[index])
                        .onSubmit {
                            textb5[index] = true
                        }
                        .containerRelativeFrame(.horizontal) {
                            width, _ in width/16
                        }
                        .containerRelativeFrame(.vertical) {
                            height, _ in height/10
                        }
                        .background(.red)
                        .disabled(stay)
                }
            }
            HStack{
                ForEach(text6.enumerated(), id: \.element)
                {index, texts in TextField("", text: $text6[index])
                        .onSubmit {
                            textb6[index] = true
                        }
                        .containerRelativeFrame(.horizontal) {
                            width, _ in width/16
                        }
                        .containerRelativeFrame(.vertical) {
                            height, _ in height/10
                        }
                        .background(.red)
                        .disabled(stay)
                }
            }
            
        }
        .padding(10)
        .onAppear()
        {
            pokemon.grabPokemon()
            for letter in pokemon.name
            {
                name.append(String(letter))
            }
            while name.count < 12
            {
                name.append("")
            }
            print(name)
        }
        .alert("You Win", isPresented: $right)
        {
            Text("Congrats, You guessed \(pokemon.name) Correctly!")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
        
        .alert("You Lose", isPresented: $done)
        {
            Text("I'm Sorry, The Correct answer was \(pokemon.name), But goodluck next time")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
        
    }
    func isGuess6(counted: Int) -> Bool
    {
        if(counted == 6)
        {
            return true
        }
        else
        {
            return false
        }
    }
    func toString(splitup: [String]) -> String
    {
        var ans = ""
        for letters in splitup
        {
            ans += letters
        }
        return ans
    }
    func allFin(boolAr: [Bool]) -> Bool
    {
        var f = true
        for b in boolAr
        {
            f = b && f
        }
        return f
    }
    func isRight(guess: String,pokemon: String) -> Bool
    {
        
        return false
    }
}
#Preview {
    ContentView()
}
