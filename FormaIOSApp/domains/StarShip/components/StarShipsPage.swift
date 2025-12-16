import SwiftUI

struct StarShipsPage: View {
    
    @StateObject var starShipsViewModel = StarShipViewModel()
    
    var body: some View {
        NavigationStack {
            
            List {
                ForEach(starShipsViewModel.starShips) {starShip in
                    NavigationLink(starShip.name, destination: StarShipDetails(starShip: starShip))
                }
            }
            .navigationTitle("Star Ships")
            
        }
    }
}

#Preview {
    StarShipsPage()
}
