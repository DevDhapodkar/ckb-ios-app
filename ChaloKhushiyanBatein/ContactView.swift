import SwiftUI

struct ContactView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color.clear
                
                ScrollView {
                    VStack(spacing: 25) {
                        Text("Contact Us")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.top, 40)
                        
                        VStack(spacing: 15) {
                            Text("Get In Touch")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            ContactRow(title: "Toll Free", value: "1800 120 327 733", icon: "phone.fill", color: .green, link: "tel:1800120327733")
                            ContactRow(title: "WhatsApp", value: "+91 77759 64171", icon: "message.fill", color: .green, link: "https://wa.me/+917775964171")
                        }
                        .padding()
                        .glassmorphic()
                        
                        VStack(spacing: 15) {
                            Text("Location")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            VStack(alignment: .leading, spacing: 10) {
                                HStack {
                                    Image(systemName: "mappin.and.ellipse")
                                        .font(.title3)
                                        .foregroundColor(.red)
                                    Text("Address")
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                }
                                
                                Text("1st Floor, Dr. RajKumar Rughwani Building Mohan Lal, Mohanlal Rughwani Marg, Jaripatka, Nagpur, Maharashtra 440014")
                                    .font(.subheadline)
                                    .foregroundColor(.white.opacity(0.8))
                                
                                Button(action: {
                                    let urlString = "https://www.google.com/maps?kgmid=/g/11rxqj18vr&hl=en-IN&kgs=d760a78533e2adcc&shndl=30&shem=lose&um=1&ie=UTF-8&fb=1&gl=in&sa=X&geocode=KY_5LLefwdQ7MYmF04EgCN4j&daddr=1st+Floor,+Dr.+RajKumar+Rughwani+Building+Mohan+Lal,+Mohanlal+Rughwani+Marg,+Jaripatka,+Nagpur,+Maharashtra+440014"
                                    if let url = URL(string: urlString) {
                                        UIApplication.shared.open(url)
                                    }
                                }) {
                                    HStack {
                                        Text("Open in Maps")
                                            .fontWeight(.bold)
                                        Image(systemName: "map.fill")
                                    }
                                    .foregroundColor(.white)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.blue.opacity(0.8))
                                    .cornerRadius(12)
                                }
                                .bouncy()
                                .padding(.top, 5)
                            }
                        }
                        .padding()
                        .glassmorphic()
                        
                        VStack(spacing: 15) {
                            Text("Social Media")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            Button(action: {
                                if let url = URL(string: "https://www.chalokhushiyanbatein.in") {
                                    UIApplication.shared.open(url)
                                }
                            }) {
                                HStack {
                                    Image(systemName: "globe")
                                        .font(.title3)
                                        .foregroundColor(.blue)
                                    Text("Visit Website")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                    Spacer()
                                    Image(systemName: "arrow.up.right.square")
                                        .foregroundColor(.white.opacity(0.5))
                                }
                                .padding(10)
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(12)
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

struct ContactRow: View {
    var title: String
    var value: String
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
                
                VStack(alignment: .leading) {
                    Text(title)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.6))
                    Text(value)
                        .font(.headline)
                        .foregroundColor(.white)
                }
                .padding(.leading, 10)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.white.opacity(0.5))
                    .font(.caption)
            }
            .padding(10)
            .background(Color.white.opacity(0.1))
            .cornerRadius(15)
        }
        .bouncy()
    }
}
