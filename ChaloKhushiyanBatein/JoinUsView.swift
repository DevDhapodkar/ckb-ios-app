import SwiftUI

struct JoinUsView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color.clear
                
                ScrollView {
                    VStack(spacing: 25) {
                        Text("Join Us")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.top, 40)
                        
                        VStack(spacing: 20) {
                            Text("Be a part of our journey")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            Text("सिर्फ़ सलाह नहीं, साथ भी देते हैं हम.")
                                .font(.headline)
                                .italic()
                                .foregroundColor(.white.opacity(0.8))
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            JoinLinkRow(title: "Join As Volunteer", icon: "hand.raised.fill", color: .orange, link: "https://docs.google.com/forms/d/e/1FAIpQLSegxpHzUfxb3-lIAmnRzH1ntN_gSRRBOdvN6MIfQc8RxhtEkQ/viewform")
                            JoinLinkRow(title: "Join As Intern", icon: "laptopcomputer", color: .blue, link: "https://forms.gle/8zk7mdeRfZLwg59VA")
                            JoinLinkRow(title: "Become a Sponsor", icon: "star.fill", color: .yellow, link: "https://www.chalokhushiyanbatein.in/donatons.html")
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

struct JoinLinkRow: View {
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
                
                Image(systemName: "safari.fill")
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
