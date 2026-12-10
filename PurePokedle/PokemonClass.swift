//
//  PokemonClass.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/9/26.
//

import Foundation
class PokemonClass{
    var name = ""
    
    func grabPokemon(){
        if let fileURL = Bundle.main.url(forResource: "pokemon_names", withExtension: "txt") {
            do {
                let content = try String(contentsOf: fileURL, encoding: .utf8)
                var array = content.split(whereSeparator:\.isNewline)
                name = String(array.randomElement() ?? "")
            //    print(name)
            } catch {
                print("Failed to read file: \(error.localizedDescription)")
            }
        }
        

    }
    
    
    
    
}
