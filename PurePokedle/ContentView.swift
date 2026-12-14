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
    @FocusState var focusfield: Int?
    
    
    
    
    var body: some View {
        VStack {
            HStack{
                ForEach(text.enumerated(), id: \.element)
                {index, texts in TextField("", text: $text[index])
                        .focused($focusfield, equals: index)
                        .onKeyPress(.delete)
                        {
                            if(text[index].count == 0)
                            {
                                focusfield! -= 1
                            }
                            return .handled
                        }
                        .onChange(of: text[index])
                        {
                            if(text[index].count == 1)
                            {
                                
                            }
                        }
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
    func split(guess: String) -> [String]
    {
        var ans: [String] = Array(repeating: "", count: 12)
        for i in 0...11
        {
            for letter in guess
            {
                ans[i] = String(letter)
            }
        }
        return ans
    }
}
#Preview {
    ContentView()
}
