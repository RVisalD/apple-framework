//
//  CustomButton.swift
//  Apple-Framework
//
//  Created by RatanakVisal on 21/12/25.
//

import SwiftUI

struct CustomButton: View {
    let title: String
    
    var body: some View {
        Text(title)
            .font(.title2)
            .fontWeight(.semibold)
            .frame(width: 280, height: 50)
            .background(.red)
            .foregroundColor(.white)
            .cornerRadius(10)
    }
}

