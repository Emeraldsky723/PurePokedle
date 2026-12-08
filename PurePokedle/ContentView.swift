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
    
    @State var counter = 0
    
    
    
    @State var stay = false
    @State var stay1 = false
    @State var stay2 = false
    @State var stay3 = false
    
    
    var body: some View {
        VStack {
            
            
            TextField("", text: $text)
                .onSubmit {
                    counter = counter + 1
                    print(counter)
                }
                .frame(width: 370, height: 100)
                .background(.red)
            
            
            
            if(counter == 1 || stay){
                
                TextField("", text: $text2)
                    .onSubmit {
                        counter = counter + 1
                        print(counter)
                    }
                    .frame(width: 370, height: 100)
                    .background(.red)
                    .onAppear(){
                        stay = true
                    }
                
              
                
                
            }
            if(counter == 2 || stay1){
                TextField("", text: $text3)
                    .onSubmit {
                        counter = counter + 1
                        print(counter)
                    }
                    .frame(width: 370, height: 100)
                    .background(.red)
                    .onAppear(){
                        stay1 = true
                    }
            }
            if(counter == 3 || stay2){
                TextField("", text: $text4)
                    .onSubmit {
                        counter = counter + 1
                        print(counter)
                    }
                    .frame(width: 370, height: 100)
                    .background(.red)
                    .onAppear(){
                        stay2 = true
                    }
            }
            
            if(counter == 4 || stay3){
                TextField("", text: $text5)
                    .onSubmit {
                        counter = counter + 1
                        print(counter)
                    }
                    .frame(width: 370, height: 100)
                    .background(.red)
                    .onAppear(){
                        stay3 = true
                    }
            }
            
            
            
            
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
    }
    
}
#Preview {
    ContentView()
}
