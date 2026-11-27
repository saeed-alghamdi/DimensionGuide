//
//  CustomModifier.swift
//  DimensionGuide
//
//  Created by RMP on 17/06/1448 AH.
//


// MARK: BUILD CUSTOM MODIFIER

import SwiftUI

struct CustomModifier: ViewModifier {
    
    func body(content: Content) -> some View {
        content.font(.largeTitle).background(Color.white).border(Color.red, width: 0.2).shadow(color: Color.blue, radius: 5, x: 0, y: 5)
    }
    
}

struct CustomModifierView: View {
    var body: some View {
        Text("This gonna be real fun !").modifier(CustomModifier())
    }
}

struct CustomModifierView_Previews: PreviewProvider {
    static var previews: some View {
        CustomModifierView()
    }
}
