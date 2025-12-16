import SwiftUI

enum TypeChracter {
    case GOOD, NORMAL, BAD
    
    func getTintFromTypeCharacter() -> Color {
        switch(self) {
            case TypeChracter.GOOD:
                return Color.green
            case TypeChracter.BAD:
                return Color.red
            default:
                return Color.orange
        }
    }
}

public struct Character: Identifiable {
    public let id = UUID()
    var typeCharacter: TypeChracter
    var name: String
    var description: String
    var force: Float = 0
    var sagesse: Float = 0
    var tint: Color = Color.blue
    var nickName: String = "BossBoss"
}
