
import SwiftUI

struct FrameworkGridView: View{
    
    @StateObject var viewModel = FrameworkGridViewModel()
    
    var body: some View{
        NavigationView{
            List{
                ForEach(MockData.frameworks){ framework in
                    NavigationLink(
                        destination: FrameworkDetailView(
                            framework: framework,
                            isShowing: $viewModel.isShowing
                        )
                    ){
                        FrameworkView(framework: framework)
                    }
                }
            }
            .navigationTitle("🍎 Frameworks")
        }
        .accentColor(Color(.label))
    }
}

#Preview {
    FrameworkGridView()
        .preferredColorScheme(.dark)
}
