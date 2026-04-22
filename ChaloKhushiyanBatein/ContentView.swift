import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            BackgroundBlobsView()
            
            TabView {
                HomeView()
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }
                    .toolbarBackground(.hidden, for: .tabBar)
                
                DonationView()
                    .tabItem {
                        Label("Donate", systemImage: "heart.fill")
                    }
                    .toolbarBackground(.hidden, for: .tabBar)
                
                JoinUsView()
                    .tabItem {
                        Label("Join Us", systemImage: "person.3.fill")
                    }
                    .toolbarBackground(.hidden, for: .tabBar)
                
                AboutUsView()
                    .tabItem {
                        Label("About", systemImage: "info.circle.fill")
                    }
                    .toolbarBackground(.hidden, for: .tabBar)
                
                ContactView()
                    .tabItem {
                        Label("Contact", systemImage: "phone.fill")
                    }
                    .toolbarBackground(.hidden, for: .tabBar)
            }
            .accentColor(.orange)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
