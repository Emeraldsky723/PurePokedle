//
//  GameView.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/11/26.
//

import SwiftData
import SwiftUI

struct GameView: View {
    
    
    @Environment(\.modelContext) var context
    @State var games: [gameSaverClass]
    
    @State var text = ""
    @State var text2 = ""
    @State var text3 = ""
    @State var text4 = ""
    @State var text5 = ""
    @State var text6 = ""
    @State var textH = ""
    
    
    @State var inputPrompter = "Place your answer here"
    @State var inputPrompter2 = ""
    @State var inputPrompter3 = ""
    @State var inputPrompter4 = ""
    @State var inputPrompter5 = ""
    @State var inputPrompter6 = ""
    
    
    
 
    
    
    @State var text2H = ""
    @State var text3H = ""
    @State var text4H = ""
    @State var text5H = ""
    @State var text6H = ""
    @State var counter = 0
    
    
    
    @State var guessColors1: [Color] = []
    @State var guessColors2: [Color] = []
    @State var guessColors3: [Color] = []
    @State var guessColors4: [Color] = []
    @State var guessColors5: [Color] = []
    @State var guessColors6: [Color] = []
    
    
    
    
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
    @State var average = " "
    
    
    
    var body: some View {
        ZStack{
           
                 
                
            
            
            VStack {
                
                ZStack{
                    
                    
                    
                    
                    RoundedRectangle(cornerRadius: 20)
                        .foregroundStyle(.orange)
                        .onAppear(){
                            
                            if(games.count != 0){
                                var totalGuesses = 0
                                
                                for i in 0..<games.count{
                                    totalGuesses+=games[i].num
                                    print(games[i].num)
                                }
                                
                                average = String(totalGuesses/games.count)
                            }
                            else{
                                average = "0"
                            }
                            
                        }
                    HStack{
                        Text("Average number of guesses including last session: ")
                            .font(.system(size: 15))
                        Text("\(average)")
                            .font(.system(size: 15))
                    }
                }
                
                
                
                //// FIRST ONE
                
                ZStack {
                    TextField(inputPrompter, text: $text)
                        .onSubmit {
                            
                            inputPrompter = ""
                            inputPrompter2 = "Input next guess here"
                            //                    .padding()
                            //                       .background(Color.rotomBlue.opacity(1), in: RoundedRectangle(cornerRadius: 10))
                            //                    .font(.system(size: 40))
                            
                            var guessSubmitterInpu = addBlanks(guessOrAnswer: text)
                            print(guessSubmitterInpu)
                            
                            array = splitItUp(guess: guessSubmitterInpu)
                            
                            right = isRight(
                                splitUpGuess: array,
                                splitUpAnswer: name
                            )
                            
                            guessColors1 = getColors(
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
                    
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.rotomBlue)
                        .focused($box1)
                        .disabled(stay)
                    
                    HStack(spacing: 4) {
                        ForEach(0..<array.count, id: \.self) { i in
                            Text(array[i] == " " ? "_" : array[i])
                                .frame(width: 22, height: 28)
                                .background(i < guessColors1.count ? guessColors1[i] : .gray)
                        }
                    }
                }
            
            
            // FIRST ONE END
            ZStack {
                TextField(inputPrompter2, text: $text2)
                    .autocorrectionDisabled()
                    .onSubmit {
                        
                        inputPrompter2 = ""
                        inputPrompter3 = "Input second guess here!"
                        
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text2)
                        print(guessSubmitterInpu)
                        
                        array2 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(
                            splitUpGuess: array2,
                            splitUpAnswer: name
                        )
                        
                        guessColors2 = getColors(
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
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.rotomBlue)
                    .focused($box2)
                    .disabled(stay1)
                HStack(spacing: 4) {
                    ForEach(0..<array2.count, id: \.self) { i in
                        Text(array2[i] == " " ? "_" : array2[i])
                            .frame(width: 22, height: 28)
                            .background(i < guessColors2.count ? guessColors2[i] : .gray)
                    }
                }
            }
            // SECOND ONE END
            ZStack {
                TextField(inputPrompter3, text: $text3)
                    .autocorrectionDisabled()
                    .onSubmit {
                        
                        inputPrompter3 = ""
                        inputPrompter4 = "Input second guess here!"
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text3)
                        print(guessSubmitterInpu)
                        
                        array3 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(
                            splitUpGuess: array3,
                            splitUpAnswer: name
                        )
                        
                        guessColors3 = getColors(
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
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.rotomBlue)
                    .focused($box3)
                    .disabled(stay2)
                HStack(spacing: 4) {
                    ForEach(0..<array3.count, id: \.self) { i in
                        Text(array3[i] == " " ? "_" : array3[i])
                            .frame(width: 22, height: 28)
                            .background(i < guessColors3.count ? guessColors3[i] : .gray)
                    }
                }
            }
            // THIRD ONE END
            ZStack {
                
                TextField(inputPrompter4, text: $text4)
                    .autocorrectionDisabled()
                    .onSubmit {
                        
                        inputPrompter4 = ""
                        inputPrompter5 = "Input second guess here!"
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text4)
                        print(guessSubmitterInpu)
                        
                        array4 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(
                            splitUpGuess: array4,
                            splitUpAnswer: name
                        )
                        
                        guessColors4 = getColors(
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
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.rotomBlue)
                    .focused($box4)
                    .disabled(stay3)
                HStack(spacing: 4) {
                    ForEach(0..<array4.count, id: \.self) { i in
                        Text(array4[i] == " " ? "_" : array4[i])
                            .frame(width: 22, height: 28)
                            .background(i < guessColors4.count ? guessColors4[i] : .gray)
                    }
                }
            }
            // FOURTH ONE DONE
            ZStack {
                TextField(inputPrompter5, text: $text5)
                    .autocorrectionDisabled()
                    .onSubmit {
                        
                        inputPrompter5 = ""
                        inputPrompter6 = "Input second guess here!"
                        
                        inputPrompter5 = ""
                        inputPrompter6 = "Input second guess here!"
                        
                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text5)
                        print(guessSubmitterInpu)
                        
                        array5 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(
                            splitUpGuess: array5,
                            splitUpAnswer: name
                        )
                        
                        guessColors5 = getColors(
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
                
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.rotomBlue)
                    .focused($box5)
                    .disabled(stay4)
                HStack(spacing: 4) {
                    ForEach(0..<array5.count, id: \.self) { i in
                        Text(array5[i] == " " ? "_" : array5[i])
                            .frame(width: 22, height: 28)
                            .background(i < guessColors5.count ? guessColors5[i] : .gray)
                    }
                }
            }
            // FIFTH ONE DONE
            ZStack {
                TextField(inputPrompter6, text: $text6)
                    .autocorrectionDisabled()
                    .onSubmit {
                        
                        
                        inputPrompter6 = ""

                        var guessSubmitterInpu = addBlanks(guessOrAnswer: text6)
                        print(guessSubmitterInpu)
                        
                        array6 = splitItUp(guess: guessSubmitterInpu)
                        
                        right = isRight(
                            splitUpGuess: array6,
                            splitUpAnswer: name
                        )
                        
                        guessColors6 = getColors(
                            splitUpGuess: array6,
                            splitUpAnswer: name
                        )
                        
                        counter = counter + 1
                        print(counter)
                        stay5 = true
                        //  focusedField = .box6
                        
                        text6H = text6
                        text6 = ""
                        
                        if counter == 6 {
                            
                            done = true
                        }
                        
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.rotomBlue)
                    .focused($box6)
                    .disabled(stay5)
                HStack(spacing: 4) {
                    ForEach(0..<array6.count, id: \.self) { i in
                        Text(array6[i] == " " ? "_" : array6[i])
                            .frame(width: 22, height: 28)
                            .background(i < guessColors6.count ? guessColors6[i] : .gray)
                    }
                }            }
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
        
        .alert(
            "Congrats, You guessed \(pokemon.name) Correctly!",
            isPresented: $right
        ) {
            Button("Ok") {
                
                context.insert(gameSaverClass(num: counter, win: true))
                try? context.save()
                average = ""
                if(games.count != 0){
             
                    
                    var totalGuesses = 0
                    
                    for i in 0..<games.count{
                        totalGuesses+=games[i].num
                        print(games[i].num)
                    }
                    
                    average = String(totalGuesses/games.count)
                }
                else{
                    average = "0"
                }
                
                
                
                
                right = false
                
                text = ""
                text2 = ""
                text3 = ""
                text4 = ""
                text5 = ""
                text6 = ""
                
                
                textH = ""
                text2H = ""
                text3H = ""
                text4H = ""
                text5H = ""
                text6H = ""
                counter = 0
                guessSubmitterInput = []
                guessSubmitterInput2 = []
                guessSubmitterInput3 = []
                guessSubmitterInput4 = []
                guessSubmitterInput5 = []
                guessSubmitterInput6 = []
                stay = false
                stay1 = true
                stay2 = true
                stay3 = true
                stay4 = true
                stay5 = true
                
                inputPrompter = "Place your answer here"
                inputPrompter2 = ""
                pokemon.grabPokemon()
                
                name = []
                for letter in pokemon.name {
                    name.append(String(letter))
                }
                while name.count < 12 {
                    name.append(" ")
                }
                print(name)
                
                
            }
            Button("New Game") {
                
                context.insert(gameSaverClass(num: counter, win: true))
                try? context.save()
                
                average = ""
                if(games.count != 0){
                  
                    
                    var totalGuesses = 0
                    
                    for i in 0..<games.count{
                        totalGuesses+=games[i].num
                        print(games[i].num)
                    }
                    
                    average = String(totalGuesses/games.count)
                }
                else{
                    average = "0"
                }
                
                right = false
                
                textH = ""
                
                text2H = ""
                text3H = ""
                text4H = ""
                text5H = ""
                text6H = ""
                counter = 0
                
                guessColors1 = []
                guessColors2 = []
                guessColors3 = []
                guessColors4 = []
                guessColors5 = []
                guessColors6 = []
                
                
                guessSubmitterInput = []
                guessSubmitterInput2 = []
                guessSubmitterInput3 = []
                guessSubmitterInput4 = []
                guessSubmitterInput5 = []
                guessSubmitterInput6 = []
                stay = false
                stay1 = true
                stay2 = true
                stay3 = true
                stay4 = true
                stay5 = true
                
                inputPrompter = "Place your answer here"
                inputPrompter2 = ""
                pokemon.grabPokemon()
                
                name = []
                for letter in pokemon.name {
                    name.append(String(letter))
                }
                while name.count < 12 {
                    name.append(" ")
                }
                print(name)
                
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.rotom)
        
        .alert(
            "I'm Sorry, The Correct answer was \(pokemon.name), But goodluck next time",
            isPresented: $done
        ) {
            Button("Ok") {
                
                context.insert(gameSaverClass(num: counter, win: false))
                try? context.save()
                
                average = ""
                if(games.count != 0){
              
                    
                    var totalGuesses = 0
                    
                    for i in 0..<games.count{
                        totalGuesses+=games[i].num
                        print(games[i].num)
                    }
                    
                    average = String(totalGuesses/games.count)
                }
                else{
                    average = "0"
                }
                
                right = false
                
                textH = ""
                
                text2H = ""
                text3H = ""
                text4H = ""
                text5H = ""
                text6H = ""
                counter = 0
                
                guessColors1 = []
                guessColors2 = []
                guessColors3 = []
                guessColors4 = []
                guessColors5 = []
                guessColors6 = []
                
                text = ""
                text2 = ""
                text3 = ""
                text4 = ""
                text5 = ""
                text6 = ""
                
                guessSubmitterInput = []
                guessSubmitterInput2 = []
                guessSubmitterInput3 = []
                guessSubmitterInput4 = []
                guessSubmitterInput5 = []
                guessSubmitterInput6 = []
                stay = false
                stay1 = true
                stay2 = true
                stay3 = true
                stay4 = true
                stay5 = true
                
                inputPrompter = "Place your answer here"
                
                pokemon.grabPokemon()
                
                name = []
                for letter in pokemon.name {
                    name.append(String(letter))
                }
                while name.count < 12 {
                    name.append(" ")
                }
                print(name)
                
                
            }
            Button("New Game") {
                
                
                context.insert(gameSaverClass(num: counter, win: false))
                try? context.save()
                average = ""
                if(games.count != 0){
                  
                    
                    var totalGuesses = 0
                    
                    for i in 0..<games.count{
                        totalGuesses+=games[i].num
                        print(games[i].num)
                    }
                    
                    average = String(totalGuesses/games.count)
                }
                else{
                    average = "0"
                }
                right = false
                
                textH = ""
                
                text2H = ""
                text3H = ""
                text4H = ""
                text5H = ""
                text6H = ""
                counter = 0
                
                
                
                guessColors1 = []
                guessColors2 = []
                guessColors3 = []
                guessColors4 = []
                guessColors5 = []
                guessColors6 = []
                
                
                text = ""
                text2 = ""
                text3 = ""
                text4 = ""
                text5 = ""
                text6 = ""
                
                guessSubmitterInput = []
                guessSubmitterInput2 = []
                guessSubmitterInput3 = []
                guessSubmitterInput4 = []
                guessSubmitterInput5 = []
                guessSubmitterInput6 = []
                stay = false
                stay1 = true
                stay2 = true
                stay3 = true
                stay4 = true
                stay5 = true
                
                inputPrompter = "Place your answer here"
                
                pokemon.grabPokemon()
                
                name = []
                for letter in pokemon.name {
                    name.append(String(letter))
                }
                while name.count < 12 {
                    name.append(" ")
                }
                print(name)
                
            }
            
        }
      .frame(maxWidth: .infinity, maxHeight: .infinity)
      .onTapGesture {
          box1 = false
          box2 = false
          box3 = false
          box4 = false
          box5 = false
          box6 = false
      }
    }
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

    while i < 12 {

        if splitUpGuess[i] != splitUpAnswer[i] {
            correct = false
        }

        i += 1
    }

    return correct

}


func getGreens(splitUpGuess: [String], splitUpAnswer: [String]) -> [Int] {
    var holder: [Int] = []
    for i in 0..<splitUpAnswer.count {
        if (splitUpGuess[i] == splitUpAnswer[i])  {
            holder.append(i)
        }
    }
    return (holder)
}

func checkForGreen(list: [Int], i: Int) -> Bool {
    var checker = false

    for j in 0..<list.count {
        if i == list[j] {
            checker = true
        }

    }

    return checker
}


func getColors(splitUpGuess: [String], splitUpAnswer: [String]) -> [Color] {
    var result = Array(repeating: Color.gray, count: splitUpAnswer.count)
    var remainingAnswer = splitUpAnswer
    for i in 0..<splitUpAnswer.count {
        if splitUpGuess[i] == splitUpAnswer[i] {
            result[i] = .green
            remainingAnswer[i] = ""
        }
    }
    
        for i in 0..<splitUpGuess.count {
            if result[i] != .green && splitUpGuess[i] != " " {
                if let matchIndex = remainingAnswer.firstIndex(of: splitUpGuess[i]) {
                    result[i] = .yellow
                    remainingAnswer[matchIndex] = ""
                }
            }
        }
    
    
    return result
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
func split(guess: String) -> [String] {
    var ans: [String] = Array(repeating: "", count: 12)
    for i in 0...11 {
        for letter in guess {
            ans[i] = String(letter)
        }
    }
    return ans
}
//
//#Preview {
//    GameView()
//}
