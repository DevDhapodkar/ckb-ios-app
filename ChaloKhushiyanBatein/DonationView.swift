import SwiftUI

struct DonationView: View {
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Donate Material")) {
                    DonationRow(title: "Donate Food", icon: "bag.fill", color: .orange, link: "https://www.chalokhushiyanbatein.in")
                    DonationRow(title: "Donate Clothes", icon: "tshirt.fill", color: .purple, link: "https://www.chalokhushiyanbatein.in/donatons.html")
                    DonationRow(title: "Donate Stationary", icon: "pencil.and.outline", color: .blue, link: "https://www.impaac.org/fundraisers/each-one-reach-one/64e70fc7c037595c4f6881e7")
                    DonationRow(title: "Donate Hygiene Kit", icon: "cross.case.fill", color: .red, link: "https://www.impaac.org/fundraisers/help-us-in-empowering-girls-women-to-manage-her-menstruation-safely-hygienically-with-confidence/63d7c305076e7d7e1d599318")
                }
                
                Section(header: Text("Donate Surplus Food (Events/Weddings)")) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Call us toll-free at least 24 hours in advance to book the surplus food. We'll ensure it goes to those in need.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Button(action: {
                            if let url = URL(string: "tel:1800120327733") {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            HStack {
                                Image(systemName: "phone.circle.fill")
                                Text("Call 1800 120 327 733")
                            }
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.green)
                            .cornerRadius(10)
                        }
                    }
                    .padding(.vertical, 5)
                }
            }
            .listStyle(InsetGroupedListStyle())
            .navigationTitle("Donations")
        }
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
                    .foregroundColor(.white)
                    .frame(width: 30, height: 30)
                    .background(color)
                    .cornerRadius(8)
                
                Text(title)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Image(systemName: "arrow.up.right.square")
                    .foregroundColor(.gray)
            }
        }
    }
}

struct DonationView_Previews: PreviewProvider {
    static var previews: some View {
        DonationView()
    }
}
