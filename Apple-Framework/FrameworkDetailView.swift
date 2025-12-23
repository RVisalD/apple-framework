//
//  FrameworkDetailView.swift
//  Apple-Framework
//
//  Created by RatanakVisal on 21/12/25.
//

import SwiftUI

struct FrameworkDetailView: View {
    
    let framework: Framework
    @Binding var isShowing: Bool
    @State private var isShowingSafariView = false
    
    var body: some View {
        VStack{
            DismissButton(isShowing: $isShowing)
            Spacer()
            FrameworkView(framework: framework)
            Text(framework.description)
                .font(.body)
                .padding()
            Spacer()
            Button{
                isShowingSafariView = true
            } label: {
                CustomButton(title: "Learn More")
            }
        }
        .sheet(isPresented: $isShowingSafariView) {
            SafariView(url: URL(string: framework.urlString) ?? URL(string: "https://www.apple.com")!)
        }
    }
}

#Preview {
    FrameworkDetailView(framework: MockData.sampleFramework, isShowing: .constant(false))
        .preferredColorScheme(.dark)
}
