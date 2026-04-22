import SwiftUI

struct JoinUsView: View {
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Be a part of our journey")) {
                    Text("सिर्फ़ सलाह नहीं, साथ भी देते हैं हम.")
                        .font(.headline)
                        .italic()
                        .padding(.vertical, 5)
                    
                    JoinLinkRow(title: "Join As Volunteer", icon: "hand.raised.fill", color: .orange, link: "https://docs.google.com/forms/d/e/1FAIpQLSegxpHzUfxb3-lIAmnRzH1ntN_gSRRBOdvN6MIfQc8RxhtEkQ/viewform")
                    JoinLinkRow(title: "Join As Intern", icon: "laptopcomputer", color: .blue, link: "https://forms.gle/8zk7mdeRfZLwg59VA")
                    JoinLinkRow(title: "Become a Sponsor", icon: "star.fill", color: .yellow, link: "https://www.chalokhushiyanbatein.in/donatons.html")
                }
            }
            .listStyle(InsetGroupedListStyle())
            .navigationTitle("Join Us")
        }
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
                    .foregroundColor(.white)
                    .frame(width: 30, height: 30)
                    .background(color)
                    .cornerRadius(8)
                
                Text(title)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Image(systemName: "safari")
                    .foregroundColor(.gray)
            }
        }
    }
}

struct JoinUsView_Previews: PreviewProvider {
    static var previews: some View {
        JoinUsView()
    }
}
