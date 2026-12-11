//
//  ContentView.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/7/26.
//

import SwiftUI


struct ContentView: View {
    
    
   
    
    // I got this from stackoverflow and the ai that shows up when you make a google search. I am not usuing it in the exact intended way but it will work for my purpouses.
    enum NextBox: Hashable {
        case box1
        case box2
        case box3
        case box4
        case box5
        case box6
        case clickOff
        
       }
    
    
    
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
    
    
    @FocusState private var focusedField: NextBox?

   
 main
    
    
    
    
    var body: some View {
        VStack {

          
            //// FIRST ONE
            TextField(text, text: $text)
                .onSubmit {
                    counter = counter + 1
                   
                   
                    
           stay = true
                    stay1 = false
                    
                 print(stay1)
                    
                    focusedField = .box2
             
    
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($focusedField, equals: .box1)
     .disabled(stay)
               
// FIRST ONE END
            
            TextField("", text: $text2)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay1 = true
                    stay2 = false
                    focusedField = .box3
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($focusedField, equals: .box2)
       .disabled(stay1)
              
            
            
// SECOND ONE END
            
            
            TextField("", text: $text3)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay2 = true
                    stay3 = false
                    focusedField = .box4
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($focusedField, equals: .box3)
                .disabled(stay2)
               
            
            // THIRD ONE END
            TextField("", text: $text4)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay3 = true
          
                    stay4 = false
                    focusedField = .box5
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($focusedField, equals: .box4)
                .disabled(stay3)
               
            
        // FOURTH ONE DONE
            TextField("", text: $text5)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay4 = true
                    stay5 = false
                    focusedField = .box6
                }
                .frame(width: 370, height: 100)
                .background(.red)
                .focused($focusedField, equals: .box5)
                .disabled(stay4)
            
            // FIFTH ONE DONE
            
            TextField("", text: $text6)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                    stay5 = true
                  //  focusedField = .box6
                }
                .frame(width: 370, height: 100)
                .background(.red)
          // .focused($focusedField, equals: .box1)
                .disabled(stay5)
            
            // SIXTH ONE DONE
            
            
=======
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
>>>>>>> main
            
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
<<<<<<< HEAD
        .onTapGesture {
            focusedField = .clickOff
            print("wasssup")
        }
        .focused($focusedField, equals: .clickOff)
=======
        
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
>>>>>>> main
    }
}
#Preview {
    ContentView()
}
