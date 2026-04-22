import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color.clear // Allow blobs to show through
                
                ScrollView {
                    VStack(spacing: 25) {
                        // Logo Section
                        VStack(spacing: 15) {
                            // Placeholder for Society Logo
                            Image("SocietyLogo") // User needs to add "SocietyLogo" to Assets
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 120, height: 120)
                                .clipShape(Circle())
                                .shadow(color: .orange.opacity(0.5), radius: 20)
                                // Fallback if image is missing
                                .overlay(
                                    Circle()
                                        .stroke(LinearGradient(colors: [.orange, .yellow], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 3)
                                )
                            
                            Text("Chalo Khushiyan Batein")
                                .font(.system(size: 32, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                            
                            Text("भूखे को रोटी, प्यासे को पानी,\nआप भी बदल सकते हो, किसी की कहानी..")
                                .font(.title3)
                                .italic()
                                .foregroundColor(.white.opacity(0.8))
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .glassmorphic()
                        .bouncy()
                        
                        // Missions
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Our Missions")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 5)
                            
                            MissionCard(title: "Nutritious Meals", icon: "fork.knife", color: .orange)
                            MissionCard(title: "Educational Kits", icon: "book.fill", color: .blue)
                            MissionCard(title: "Hygiene Kits", icon: "drop.fill", color: .teal)
                        }
                        .padding()
                        .glassmorphic()
                        
                        // Initiatives
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Ongoing Initiatives")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 5)
                            
                            InitiativeRow(title: "Destitute Makeover")
                            InitiativeRow(title: "Disha A Direction")
                            InitiativeRow(title: "Ration Kits To Widow")
                            InitiativeRow(title: "Monthly Hygiene Kits")
                            InitiativeRow(title: "Monthly Study Material")
                        }
                        .padding()
                        .glassmorphic()
                        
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

struct MissionCard: View {
    var title: String
    var icon: String
    var color: Color
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title)
                .foregroundColor(.white)
                .frame(width: 50, height: 50)
                .background(
                    LinearGradient(colors: [color, color.opacity(0.5)], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .clipShape(Circle())
                .shadow(color: color.opacity(0.5), radius: 10)
            
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .padding(.leading, 10)
            
            Spacer()
        }
        .padding(10)
        .background(Color.white.opacity(0.1))
        .cornerRadius(15)
        .bouncy()
    }
}

struct InitiativeRow: View {
    var title: String
    
    var body: some View {
        HStack {
            Image(systemName: "arrow.right.circle.fill")
                .foregroundColor(.orange)
                .font(.title3)
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.white.opacity(0.9))
        }
        .padding(.vertical, 5)
    }
}
