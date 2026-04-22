import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            
            DonationView()
                .tabItem {
                    Label("Donate", systemImage: "heart.fill")
                }
            
            JoinUsView()
                .tabItem {
                    Label("Join Us", systemImage: "person.3.fill")
                }
            
            AboutUsView()
                .tabItem {
                    Label("About", systemImage: "info.circle.fill")
                }
            
            ContactView()
                .tabItem {
                    Label("Contact", systemImage: "phone.fill")
                }
        }
        .accentColor(.orange)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
