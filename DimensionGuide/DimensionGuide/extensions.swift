//
//  extensions.swift
//  DimensionGuide
//
//  Created by RMP on 17/06/1448 AH.
//

import SwiftUI


extension HorizontalAlignment {
    
    enum MyHorizontal: AlignmentID {
        
        static func defaultValue(in d: ViewDimensions) -> CGFloat {
            
            return d[HorizontalAlignment.center]
            
        }
        
        static let myAlignment = HorizontalAlignment(MyHorizontal.self)
        
    }
    
}


extension VerticalAlignment {
    
    enum MyVertical: AlignmentID {
        
        static func defaultValue(in d: ViewDimensions) -> CGFloat {
            
            return d[VerticalAlignment.center]
            
        }
        
        
        static let myAlignment = VerticalAlignment(MyVertical.self)
        
        
    }
    
}


extension Alignment {
    
    static let myAlignment = Alignment(horizontal: .MyHorizontal.myAlignment, vertical: .MyVertical.myAlignment)
    
}


extension VerticalAlignment {
    
    private enum OneThird: AlignmentID {
        
        static func defaultValue(in d: ViewDimensions) -> CGFloat {
            
            return d.height / 3
            
        }
        
    }
    
    static let onThird = VerticalAlignment(OneThird.self)
    
    
    
    private enum CrossAlignment: AlignmentID {
        
        static func defaultValue(in d: ViewDimensions) -> CGFloat {
            
            return d[.bottom]
            
        }
        
    }
    
    static let crossAlignment = VerticalAlignment(CrossAlignment.self)
    
}
