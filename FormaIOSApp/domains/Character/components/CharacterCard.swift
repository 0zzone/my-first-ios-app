import SwiftUI

struct CharacterCard: View {
    
    var character: Character
    
    
    var body: some View {
        VStack(alignment: .center, spacing: 20) {
            
            Image(systemName: "person.crop.circle")
                .font(.system(size: 100))
                .frame(width: 80, height: 80)
                
            VStack {
                Text(character.name)
                    .font(.title)
                    .bold()
                
                HStack {
                    Text(character.description)
                        .foregroundStyle(.gray)
                    
                    Badge(
                        color: character.typeCharacter.getTintFromTypeCharacter(),
                        content:character.nickName,
                    )
                }
                
            }
            
            ProgressView(value: character.sagesse <= 1.0 ? character.sagesse : 0.0) {
                HStack {
                    Image(systemName: "peacesign")
                    Text("Sagesse: \(String(format: "%.0f", character.sagesse * 100))%")
                }
            }
            .tint(character.typeCharacter.getTintFromTypeCharacter())
            
            ProgressView(value: character.force) {
                HStack {
                    Image(systemName: "bolt.fill")
                    Text("Force: \(String(format: "%.0f", character.force * 100))%")
                }
            }
            .tint(character.typeCharacter.getTintFromTypeCharacter())
        
            
        }
        .foregroundStyle(character.typeCharacter.getTintFromTypeCharacter())
        .padding(50)
        .background(LinearGradient(gradient: Gradient(colors: [character.typeCharacter.getTintFromTypeCharacter().opacity(0.2), character.typeCharacter.getTintFromTypeCharacter().opacity(0.15)]), startPoint: .top, endPoint: .bottom))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 20))
    }
}

#Preview {
    CharacterCard(character: Character(typeCharacter: TypeChracter.GOOD, name: "Maître Yoda", description: "Super Jedi", force: 0.6, sagesse: 0.89))
}
