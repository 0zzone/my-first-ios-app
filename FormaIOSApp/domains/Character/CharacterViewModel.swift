import SwiftUI
import Combine

class CharacterViewModel: ObservableObject {
    @Published var characters: [Character] = [
        Character(
            typeCharacter: TypeChracter.GOOD,
            name: "Maître Yoda",
            description: "Super Jedi",
            force: 0.97,
            sagesse: 0.88,
            tint: Color.green
        ),
        Character(
            typeCharacter: TypeChracter.BAD,
            name: "Darth Vader",
            description: "Seigneur Sith",
            force: 0.95,
            sagesse: 02,
            tint: Color.red
        ),
        Character(
            typeCharacter: TypeChracter.NORMAL,
            name: "Regular User",
            description: "Normal person",
            force: 0.55,
            sagesse: 0.8,
            tint: Color.orange
        )
    ]
}
