import SwiftUI

enum Speed: String {
    case SLOW = "Slow"
    case FAST = "Fast"
    
    func getColorBySpeed() -> Color {
        switch self {
            case .SLOW:
                return .red
            case .FAST:
                return .green
        }
    }
    
    
    func getIconBySpeed() -> String {
        switch self {
            case .SLOW:
                return "tortoise"
            case .FAST:
                return "hare.fill"
        }
        
    }
    
}

struct StarShip: Identifiable {
    let id = UUID()
    let name: String
    let speed: Speed
}
