//
//  FrameworkView.swift
//  Apple-Framework
//
//  Created by RatanakVisal on 21/12/25.
//

import SwiftUI

struct FrameworkView: View{
    let framework: Framework
    
    var body: some View{
        HStack{
            Image(framework.imageName)
                .resizable()
                .frame(width: 70, height: 70)
            Text(framework.name)
                .font(.title3)
                .fontWeight(.semibold)
                .scaledToFit()
                .minimumScaleFactor(0.6)
                .padding(.leading, 10)
        }
    }
}

#Preview {
    FrameworkView(framework: MockData.sampleFramework)
}
