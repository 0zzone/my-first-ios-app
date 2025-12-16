import SwiftUI

struct StarShipDetails: View {
    
    var starShip: StarShip
    
    var body: some View {
        
        VStack {
            
            VStack(spacing: 0) {
                Image(systemName: starShip.speed.getIconBySpeed())
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                
                Text(starShip.name)
                    .font(.largeTitle)
            }
            
            
            Badge(
                color: starShip.speed.getColorBySpeed(),
                content:starShip.speed.rawValue,
                textCase: .uppercase
            )
        }
            
    }
}

#Preview {
    StarShipDetails(starShip: StarShip(name: "Faucon", speed: Speed.SLOW))
}
