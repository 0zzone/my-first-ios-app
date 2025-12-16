import SwiftUI

struct Badge: View {
    
    var color: Color = .blue
    var content: String = "Default text"
    var textCase: Text.Case = .lowercase
    
    var body: some View {
        Text(content)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .clipShape(RoundedRectangle(cornerRadius: 50))
            .overlay{
                RoundedRectangle(cornerRadius: 50).stroke()
            }
            .foregroundStyle(color)
            .textCase(textCase)
    }
}

#Preview {
    Badge()
}
