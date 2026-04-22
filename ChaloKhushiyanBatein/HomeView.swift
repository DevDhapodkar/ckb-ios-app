import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    Image(systemName: "heart.text.square.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 150)
                        .foregroundColor(.orange)
                        .padding(.top)
                    
                    Text("Chalo Khushiyan Batein")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    Text("भूखे को रोटी, प्यासे को पानी, आप भी बदल सकते हो, किसी की कहानी..")
                        .font(.title3)
                        .italic()
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    Divider()
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Our Missions")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        MissionCard(title: "Empowering Lives Through Nutritious Meals", icon: "fork.knife", color: .orange)
                        MissionCard(title: "Empowering Lives Through Educational Kits", icon: "book.fill", color: .blue)
                        MissionCard(title: "Empowering Lives Through Hygiene Kits", icon: "drop.fill", color: .teal)
                    }
                    .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Ongoing Initiatives")
                            .font(.headline)
                        
                        InitiativeRow(title: "Destitute Makeover")
                        InitiativeRow(title: "Disha A Direction")
                        InitiativeRow(title: "Ration Kits To Widow")
                        InitiativeRow(title: "Monthly Hygiene Kits")
                        InitiativeRow(title: "Monthly Study Material Kits")
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding(.horizontal)
                    
                    Spacer(minLength: 20)
                }
            }
            .navigationTitle("Home")
        }
    }
}

struct MissionCard: View {
    var title: String
    var icon: String
    var color: Color
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.largeTitle)
                .foregroundColor(color)
                .frame(width: 60)
            
            Text(title)
                .font(.headline)
            
            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

struct InitiativeRow: View {
    var title: String
    
    var body: some View {
        HStack {
            Image(systemName: "arrow.right.circle.fill")
                .foregroundColor(.orange)
            Text(title)
                .font(.subheadline)
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
