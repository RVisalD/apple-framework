
import SwiftUI

struct FrameworkGridView: View{
    
    @StateObject var viewModel = FrameworkGridViewModel()
    
    var body: some View{
        NavigationView{
            ScrollView{
                LazyVGrid(columns: viewModel.columns){
                    ForEach(MockData.frameworks){ framework in
                        FrameworkView(framework: framework)
                            .onTapGesture {
                                viewModel.selectedFramework = framework
                            }
                    }
                }
            }
            .navigationTitle("🍎 Framework")
            .sheet(isPresented: $viewModel.isShowing)
            {
                FrameworkDetailView(framework: viewModel.selectedFramework ?? MockData.sampleFramework, isShowing: $viewModel.isShowing)
            }
        }
    }
}

#Preview {
    FrameworkGridView()
        .preferredColorScheme(.dark)
}
