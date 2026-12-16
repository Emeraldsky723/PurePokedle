//
//  GameView.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/11/26.
//

import SwiftUI

struct GameView: View {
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

    @State var guessSubmitterInput: [Int] = []
    @State var guessSubmitterInput2: [Int] = []
    @State var guessSubmitterInput3: [Int] = []
    @State var guessSubmitterInput4: [Int] = []
    @State var guessSubmitterInput5: [Int] = []
    @State var guessSubmitterInput6: [Int] = []

    @State var array: [String] = []
    @State var array2: [String] = []
    @State var array3: [String] = []
    @State var array4: [String] = []
    @State var array5: [String] = []
    @State var array6: [String] = []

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

    @FocusState var box1
    @FocusState var box2
    @FocusState var box3
    @FocusState var box4
    @FocusState var box5
    @FocusState var box6

    @FocusState private var focusedField: NextBox?

    var body: some View {
        NavigationStack{
        VStack {
            
            //// FIRST ONE
            
            
            ZStack {
                
                Rectangle()
                    .frame(width: 370, height: 100)
                
                TextField("input here", text: $text)
                    .onSubmit {
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text)
                        print(guessSubmitterInpu)
                        
                        array = splitItUp(guess: guessSubmitterInpu)
                        print(getYellow(splitUpGuess: array, splitUpAnswer: name))
                        
                        
                        right = isRight(splitUpGuess: array, splitUpAnswer: name)
                        
                        
                        guessSubmitterInput = getGreens(
                            splitUpGuess: array,
                            splitUpAnswer: name
                        )
                        
                        
                        
                        counter = counter + 1
                        
                        stay = true
                        stay1 = false
                        
                        print(stay1)
                        
                        focusedField = .box2
                        
                        textH = text
                        text = ""
                        
                    }
                   // .textFieldStyle(.roundedBorder)
                    .tint(.black)
                    .focused($focusedField, equals: .box1)
                //   .disabled(stay)
                
                HStack{
                    
                    ForEach(0..<textH.count, id: \.self) { i in
                        
                        
                        
                        if checkForGreen(list: guessSubmitterInput, i: i) {
                            
                            Text(array[i])
                                .background(.green)
                            
                            
                        }
                        else{
                            Text(array[i])
                                .background(.gray)
                        }
                        
                        
                        
                        
                        
                        
                        
                        
                        
                        
                    }
                }
            }
            
            
            
            // FIRST ONE END
            ZStack{
                TextField("", text: $text2)
                    .onSubmit {
                        
                        
                        
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text2)
                        print(guessSubmitterInpu)
                        
                        array2 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(splitUpGuess: array2, splitUpAnswer: name)
                        
                        guessSubmitterInput2 = getGreens(
                            splitUpGuess: array2,
                            splitUpAnswer: name
                        )
                        
                        
                        
                        
                        
                        counter = counter + 1
                        print(counter)
                        stay1 = true
                        stay2 = false
                        focusedField = .box3
                        
                        text2H = text2
                        text2 = ""
                        
                        
                    }
                    .frame(width: 370, height: 100)
                   // .background(.red)
                    .focused($focusedField, equals: .box2)
                //  .disabled(stay1)
                HStack{
                    
                    ForEach(0..<text2H.count, id: \.self) { i in
                        
                        
                        
                        if checkForGreen(list: guessSubmitterInput2, i: i) {
                            
                            Text(array2[i])
                                .background(.green)
                            
                            
                        }
                        else{
                            Text(array2[i])
                                .background(.gray)
                        }
                        
                        
                        
                        
                        
                        
                        
                        
                        
                        
                    }
                }
                
            }
            // SECOND ONE END
            ZStack{
                TextField("", text: $text3)
                    .onSubmit {
                        
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text3)
                        print(guessSubmitterInpu)
                        
                        array3 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(splitUpGuess: array3, splitUpAnswer: name)
                        
                        guessSubmitterInput3 = getGreens(
                            splitUpGuess: array3,
                            splitUpAnswer: name
                        )
                        
                        
                        
                        
                        
                        
                        
                        
                        counter = counter + 1
                        print(counter)
                        stay2 = true
                        stay3 = false
                        focusedField = .box4
                        
                        text3H = text3
                        text3 = ""
                        
                        
                    }
                    .frame(width: 370, height: 100)
                  //  .background(.red)
                    .focused($focusedField, equals: .box3)
                //  .disabled(stay2)
                HStack{
                    
                    ForEach(0..<text3H.count, id: \.self) { i in
                        
                        
                        
                        if checkForGreen(list: guessSubmitterInput3, i: i) {
                            
                            Text(array3[i])
                                .background(.green)
                            
                            
                        }
                        else{
                            Text(array3[i])
                                .background(.gray)
                        }
                        
                        
                        
                        
                        
                        
                        
                        
                        
                        
                    }
                }
            }
            // THIRD ONE END
            ZStack{
                TextField("", text: $text4)
                    .onSubmit {
                        
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text4)
                        print(guessSubmitterInpu)
                        
                        array4 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(splitUpGuess: array4, splitUpAnswer: name)
                        
                        guessSubmitterInput4 = getGreens(
                            splitUpGuess: array4,
                            splitUpAnswer: name
                        )
                        
                        
                        
                        
                        
                        counter = counter + 1
                        print(counter)
                        stay3 = true
                        
                        stay4 = false
                        focusedField = .box5
                        text4H = text4
                        text4 = ""
                        
                        
                    }
                    .frame(width: 370, height: 100)
               //     .background(.red)
                    .focused($focusedField, equals: .box4)
                // .disabled(stay3)
                HStack{
                    
                    ForEach(0..<text4H.count, id: \.self) { i in
                        
                        
                        
                        if checkForGreen(list: guessSubmitterInput4, i: i) {
                            
                            Text(array4[i])
                                .background(.green)
                            
                            
                        }
                        else{
                            Text(array4[i])
                                .background(.gray)
                        }
                        
                        
                        
                        
                        
                        
                        
                        
                        
                        
                    }
                }
            }
            // FOURTH ONE DONE
            ZStack{
                TextField("", text: $text5)
                    .onSubmit {
                        
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text5)
                        print(guessSubmitterInpu)
                        
                        array5 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(splitUpGuess: array5, splitUpAnswer: name)
                        
                        guessSubmitterInput5 = getGreens(
                            splitUpGuess: array5,
                            splitUpAnswer: name
                        )
                        
                        
                        
                        
                        
                        
                        
                        
                        counter = counter + 1
                        print(counter)
                        stay4 = true
                        stay5 = false
                        focusedField = .box6
                        text5H = text5
                        text5 = ""
                        
                        
                    }
                    .frame(width: 370, height: 100)
                 //   .background(.red)
                    .focused($focusedField, equals: .box5)
                //  .disabled(stay4)
                
                HStack{
                    
                    ForEach(0..<text5H.count, id: \.self) { i in
                        
                        
                        
                        if checkForGreen(list: guessSubmitterInput5, i: i) {
                            
                            Text(array5[i])
                                .background(.green)
                            
                            
                        }
                        else{
                            Text(array5[i])
                                .background(.gray)
                        }
                        
                        
                        
                        
                        
                        
                        
                        
                        
                        
                    }
                }
            }
            // FIFTH ONE DONE
            ZStack{
                TextField("", text: $text6)
                    .onSubmit {
                        
                        
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text6)
                        print(guessSubmitterInpu)
                        
                        array6 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(splitUpGuess: array6, splitUpAnswer: name)
                        
                        guessSubmitterInput6 = getGreens(
                            splitUpGuess: array6,
                            splitUpAnswer: name
                        )
                        
                        
                        
                        
                        
                        
                        
                        
                        counter = counter + 1
                        print(counter)
                        stay5 = true
                        //  focusedField = .box6
                        
                        text6H = text6
                        text6 = ""
                        
                        
                        if counter == 6
                        {
                            
                            done = true
                        }
                        
                        
                        
                    }
                    .frame(width: 370, height: 100)
                //    .background(.red)
                // .focused($focusedField, equals: .box1)
                //   .disabled(stay5)
                HStack{
                    
                    ForEach(0..<text6H.count, id: \.self) { i in
                        
                        
                        
                        if checkForGreen(list: guessSubmitterInput6, i: i) {
                            
                            Text(array6[i])
                                .background(.green)
                            
                            
                        }
                        else{
                            Text(array6[i])
                                .background(.gray)
                        }
                        
                        
                        
                        
                        
                        
                        
                        
                        
                        
                    }
                }
            }
            // SIXTH ONE DONE
        }
        .padding(10)
        .onAppear {
            pokemon.grabPokemon()
            for letter in pokemon.name {
                name.append(String(letter))
            }
            while name.count < 12 {
                name.append(" ")
            }
            print(name)
        }
        
        
        .alert("Congrats, You guessed \(pokemon.name) Correctly!", isPresented: $right) {
            Button("Ok"){
                right = false
            }
            Button("New Game"){
                right = false
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.rotom)
        
        .alert("I'm Sorry, The Correct answer was \(pokemon.name), But goodluck next time", isPresented: $done) {
            Button("Ok"){
                done = false
                
            }
            
            
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
    }
    }

    func toString(splitup: [String]) -> String {
        var ans = ""
        for letters in splitup {
            ans += letters
        }
        return ans
    }
    
    
    func isRight(splitUpGuess: [String], splitUpAnswer: [String]) -> Bool {
        
        var i = 0
        var correct = true
        
        while(i < 12){
            
            if(splitUpGuess[i] != splitUpAnswer[i]){
                correct = false
            }
            
            i+=1
        }
        
        
        
        return correct
        
    }
    
    
    

    func getGreens(splitUpGuess: [String], splitUpAnswer: [String]) -> [Int] {

        var holder: [Int] = []
        for i in 0..<splitUpAnswer.count {

            if (splitUpGuess[i] == splitUpAnswer[i]) && splitUpAnswer[i] != " "
            {
                holder.append(i)
            }
        }

        return (holder)

    }
    
    // YELLOWS
    func getYellow(splitUpGuess: [String], splitUpAnswer: [String]) -> [Int]
    {
        
        
        
        var greens: [Int] = getGreens(splitUpGuess: splitUpGuess, splitUpAnswer: splitUpAnswer)
        
        
        var yellows: [Int] = []
        
        var changer: [String]  = splitUpGuess
        
        
        for i in 0..<changer.count{
            
            for j in 0..<splitUpAnswer.count{
                
                if ((changer[i] == splitUpAnswer[j]) && (i != j)){
                    yellows.append(i)
               
                }
            }
        }
        
        
        
        
        
//        for i in 0..<changer.count{
//            
//            for j in 0..<splitUpAnswer.count{
//                
//                if ((changer[i] == splitUpAnswer[j]) && (i != j)){
//                    changer.remove(at: i)
//                    yellows.append(i)
//                }
//                
//                for k in 0..<yellows.count{
//                    
//                    for j in 0..<greens.count{
//                        
//                        if yellows[k] != greens[j]{
//                            yellows.remove(at: k)
//                        }
//                        
//                    }
//                    
//                    
//                }
//                
//            }
//            
//            
//            
//        }
        
        return yellows
        
    }
    
    // END YELLOWS
    
    
    func checkForGreen(list: [Int], i: Int) -> Bool
    {
        var checker = false
        
        for j in 0..<list.count
        {
            if i == list[j]{
                checker = true
            }
            
            
        }
        
        return checker
    }
    
    
    
    
    
    

    func addBlanks(guessOrAnswer: String) -> String {

        var holder = guessOrAnswer

        if guessOrAnswer.count < 12 {
            for i in 0..<(12 - guessOrAnswer.count) {
                holder = holder + " "
            }

        }

        return holder
    }

    func splitItUp(guess: String) -> [String] {

        var retuerner: [String] = []

        for letter in guess {
            retuerner.append(String(letter))
        }
        while retuerner.count < 12 {
            retuerner.append(" ")
        }
        print(retuerner)

        return (retuerner)
    }

    func allFin(boolAr: [Bool]) -> Bool {
        var f = true
        for b in boolAr {
            f = b && f
        }
        return f
    }
//    func isRight(guess: String, pokemon: String) -> Bool {
//
//        return false
//    }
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
    GameView()
}
