//
//  CustomStack.swift
//  DimensionGuide
//
//  Created by RMP on 17/06/1448 AH.
//


// MARK: BUILD CUSTOM STACK 

import SwiftUI

struct CustomStack<Content: View>: View {
    
    let content: () -> Content
    
    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }
    
    var body: some View {
        
        VStack(spacing: 10) {
            
            content()
            
        }.font(.largeTitle).background(Color.white).border(Color.red, width: 0.2).shadow(color: Color.black, radius: 5, x: 0, y: 5)
        
    }
}


struct CustomStack_Preview: PreviewProvider {
    
    static var previews: some View {
        
        CustomStack {
            Text("Hi there")
        }
        
    }
    
}
