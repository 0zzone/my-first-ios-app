import SwiftUI
import Combine

class StarShipViewModel: ObservableObject {
    @Published var starShips: [StarShip] = [
        StarShip(name:"Faucon Milenium", speed: Speed.FAST),
        StarShip(name:"Croiseur interstélien", speed: Speed.SLOW),
        StarShip(name:"Étoile noire", speed: Speed.SLOW),
    ]
}
