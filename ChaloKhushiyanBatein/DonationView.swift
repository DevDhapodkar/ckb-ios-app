import SwiftUI

struct DonationView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color.clear
                
                ScrollView {
                    VStack(spacing: 25) {
                        Text("Donations")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.top, 40)
                        
                        VStack(spacing: 15) {
                            Text("Donate Material")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            DonationRow(title: "Donate Food", icon: "bag.fill", color: .orange, link: "https://www.chalokhushiyanbatein.in")
                            DonationRow(title: "Donate Clothes", icon: "tshirt.fill", color: .purple, link: "https://www.chalokhushiyanbatein.in/donatons.html")
                            DonationRow(title: "Donate Stationary", icon: "pencil.and.outline", color: .blue, link: "https://www.impaac.org/fundraisers/each-one-reach-one/64e70fc7c037595c4f6881e7")
                            DonationRow(title: "Donate Hygiene Kit", icon: "cross.case.fill", color: .red, link: "https://www.impaac.org/fundraisers/help-us-in-empowering-girls-women-to-manage-her-menstruation-safely-hygienically-with-confidence/63d7c305076e7d7e1d599318")
                        }
                        .padding()
                        .glassmorphic()
                        
                        VStack(spacing: 15) {
                            Text("Surplus Food (Events/Weddings)")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            Text("Call us toll-free at least 24 hours in advance to book the surplus food. We'll ensure it goes to those in need.")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.8))
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            Button(action: {
                                if let url = URL(string: "tel:1800120327733") {
                                    UIApplication.shared.open(url)
                                }
                            }) {
                                HStack {
                                    Image(systemName: "phone.circle.fill")
                                        .font(.title2)
                                    Text("Call 1800 120 327 733")
                                        .fontWeight(.bold)
                                }
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(LinearGradient(colors: [.green, .mint], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .cornerRadius(15)
                                .shadow(color: .green.opacity(0.5), radius: 10)
                            }
                            .bouncy()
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

struct DonationRow: View {
    var title: String
    var icon: String
    var color: Color
    var link: String
    
    var body: some View {
        Button(action: {
            if let url = URL(string: link) {
                UIApplication.shared.open(url)
            }
        }) {
            HStack {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundColor(.white)
                    .frame(width: 45, height: 45)
                    .background(color)
                    .cornerRadius(12)
                    .shadow(color: color.opacity(0.4), radius: 5)
                
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.leading, 10)
                
                Spacer()
                
                Image(systemName: "arrow.up.right.circle.fill")
                    .foregroundColor(.white.opacity(0.5))
                    .font(.title2)
            }
            .padding(10)
            .background(Color.white.opacity(0.1))
            .cornerRadius(15)
        }
        .bouncy()
    }
}
