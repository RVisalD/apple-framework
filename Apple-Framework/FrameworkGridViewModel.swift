//
//  FrameworkGridViewModel.swift
//  Apple-Framework
//
//  Created by RatanakVisal on 21/12/25.
//

import SwiftUI
import Combine

final class FrameworkGridViewModel: ObservableObject {
    
    var selectedFramework: Framework? {
        didSet{ isShowing = true }
    }
    
    
    @Published var isShowing = false
    
    let columns = Array(repeating: GridItem(.flexible()), count: 3)
    
}
