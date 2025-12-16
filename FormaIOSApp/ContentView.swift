import SwiftUI

struct ContentView: View {
    
    var body: some View {
        
        ZStack {
            
            TabView {
                Tab("Jedis", systemImage: "person.2.shield") {
                    CharactersPage()
                }


                Tab("Star Ships", systemImage: "hare.fill") {
                    StarShipsPage()
                }


                Tab("Account", systemImage: "person.crop.circle.fill") {
                    AccountPage()
                }
            }
            
        }
        
        


        
        
    }
}

#Preview {
    ContentView()
}
