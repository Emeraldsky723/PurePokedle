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
    
    @State var textH = ""
    @State var text2H = ""
    @State var text3H = ""
    @State var text4H = ""
    @State var text5H = ""
    @State var text6H = ""
    
    @State var counter = 0
    
    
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
    
    
    
    
    
    
    var body: some View {
        VStack {
            
            
            //// FIRST ONE
            
            
            ZStack{
         
                
                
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
                
                
                Text(text)
                        .background(.blue)
            }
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
              //  .disabled(stay1)
            
            
            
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
              //  .disabled(stay2)
            
            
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
        }
    }
}
  
#Preview {
    ContentView()
}
