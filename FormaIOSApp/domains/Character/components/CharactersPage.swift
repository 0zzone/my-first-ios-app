import SwiftUI

struct CharactersPage: View {
    
    @StateObject var charactersViewModel = CharacterViewModel()
    
    var body: some View {
        
        NavigationStack {
        
            ScrollView {
                
                VStack (spacing: 20){
                    ForEach(charactersViewModel.characters) { character in
                        CharacterCard(character: character)
                    }
                }
                .padding(.bottom, 50)
                .padding(10)
                
                
            }

            .scrollIndicators(.hidden)
            .navigationTitle("Jedis")
        }
    }
}

#Preview {
    CharactersPage()
}
