import SwiftUI

struct AboutUsView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color.clear
                
                ScrollView {
                    VStack(spacing: 25) {
                        Text("About Us")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.top, 40)
                        
                        VStack(alignment: .leading, spacing: 20) {
                            HStack {
                                Image(systemName: "person.2.circle.fill")
                                    .font(.system(size: 40))
                                    .foregroundColor(.orange)
                                
                                Text("Five Fold Maitri Society")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                            }
                            
                            Divider().background(Color.white.opacity(0.3))
                            
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Our Objective")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                
                                Text("The society's primary objective is to provide basic sustenance to those in need, specifically, quality food. Our goal is to ensure that no individual in the city goes to bed hungry.")
                                    .font(.body)
                                    .foregroundColor(.white.opacity(0.8))
                                    .lineSpacing(4)
                            }
                            
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Our Vision")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                
                                Text("The Five Fold Maitri Society envisions promoting joy and contentment among individuals irrespective of their caste or creed. The primary goal is to elevate the quality of life for the underprivileged by providing them with access to quality food and education, while instilling in them the essence of virtuous living.")
                                    .font(.body)
                                    .foregroundColor(.white.opacity(0.8))
                                    .lineSpacing(4)
                            }
                            
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Future Goals")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                
                                Text("In the near future, our society aims to support widows by providing them with monthly rations and basic necessities. Additionally, we intend to establish schools, day care centers, old age homes, and community kitchens to aid the underprivileged members of our community.")
                                    .font(.body)
                                    .foregroundColor(.white.opacity(0.8))
                                    .lineSpacing(4)
                            }
                        }
                        .padding()
                        .glassmorphic()
                        .bouncy()
                        
                        Spacer(minLength: 40)
                    }
                    .padding()
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}
