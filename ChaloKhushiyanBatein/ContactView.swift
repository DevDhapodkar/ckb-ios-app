import SwiftUI

struct ContactView: View {
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Get In Touch")) {
                    ContactRow(title: "Toll Free", value: "1800 120 327 733", icon: "phone.fill", color: .green, link: "tel:1800120327733")
                    ContactRow(title: "WhatsApp", value: "+91 77759 64171", icon: "message.fill", color: .green, link: "https://wa.me/+917775964171")
                }
                
                Section(header: Text("Location")) {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Image(systemName: "mappin.and.ellipse")
                                .foregroundColor(.red)
                            Text("Address")
                                .fontWeight(.bold)
                        }
                        
                        Text("1st Floor, Dr. RajKumar Rughwani Building Mohan Lal, Mohanlal Rughwani Marg, Jaripatka, Nagpur, Maharashtra 440014")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Button(action: {
                            let urlString = "https://www.google.com/maps?kgmid=/g/11rxqj18vr&hl=en-IN&kgs=d760a78533e2adcc&shndl=30&shem=lose&um=1&ie=UTF-8&fb=1&gl=in&sa=X&geocode=KY_5LLefwdQ7MYmF04EgCN4j&daddr=1st+Floor,+Dr.+RajKumar+Rughwani+Building+Mohan+Lal,+Mohanlal+Rughwani+Marg,+Jaripatka,+Nagpur,+Maharashtra+440014"
                            if let url = URL(string: urlString) {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            Text("Open in Maps")
                                .foregroundColor(.blue)
                                .padding(.top, 5)
                        }
                    }
                    .padding(.vertical, 5)
                }
                
                Section(header: Text("Social Media")) {
                    Button(action: {
                        if let url = URL(string: "https://www.chalokhushiyanbatein.in") {
                            UIApplication.shared.open(url)
                        }
                    }) {
                        HStack {
                            Image(systemName: "globe")
                                .foregroundColor(.blue)
                            Text("Visit Website")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
            .listStyle(InsetGroupedListStyle())
            .navigationTitle("Contact Us")
        }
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
                    .foregroundColor(.white)
                    .frame(width: 30, height: 30)
                    .background(color)
                    .cornerRadius(8)
                
                VStack(alignment: .leading) {
                    Text(title)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(value)
                        .foregroundColor(.primary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .font(.caption)
            }
        }
    }
}

struct ContactView_Previews: PreviewProvider {
    static var previews: some View {
        ContactView()
    }
}
