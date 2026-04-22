import SwiftUI

struct AboutUsView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Image(systemName: "person.2.circle.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 100)
                        .foregroundColor(.orange)
                        .frame(maxWidth: .infinity)
                        .padding(.top)
                    
                    Text("About Us")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Text("Five Fold Maitri Society")
                        .font(.headline)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Divider()
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Our Objective")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("The society's primary objective is to provide basic sustenance to those in need, specifically, quality food. Our goal is to ensure that no individual in the city goes to bed hungry.")
                            .font(.body)
                            .lineSpacing(4)
                        
                        Text("Our Vision")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.top, 10)
                        
                        Text("The Five Fold Maitri Society envisions promoting joy and contentment among individuals irrespective of their caste or creed. The primary goal is to elevate the quality of life for the underprivileged by providing them with access to quality food and education, while instilling in them the essence of virtuous living.")
                            .font(.body)
                            .lineSpacing(4)
                        
                        Text("Future Goals")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.top, 10)
                        
                        Text("In the near future, our society aims to support widows by providing them with monthly rations and basic necessities. Additionally, we intend to establish schools, day care centers, old age homes, and community kitchens to aid the underprivileged members of our community. Our goal is to create a better future for all individuals, regardless of their socioeconomic status.")
                            .font(.body)
                            .lineSpacing(4)
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 30)
                }
            }
            .navigationTitle("About Us")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct AboutUsView_Previews: PreviewProvider {
    static var previews: some View {
        AboutUsView()
    }
}
