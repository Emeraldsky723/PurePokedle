//
//  gameSaverClass.swift
//  PurePokedle
//
//  Created by Suraj Srivastava on 12/16/26.
//

import Foundation
import SwiftData


@Model
class gameSaverClass: Identifiable{
    
    var num: Int
    var win: Bool
    
    
    init(num: Int, win: Bool) {
        self.num = num
        self.win = win
    }
    
    
    
}
