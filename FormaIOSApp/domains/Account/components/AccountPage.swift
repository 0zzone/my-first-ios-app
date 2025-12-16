import SwiftUI

struct AccountPage: View {
    
    let imageWidth: CGFloat = 150
    
    @StateObject var accountInformation = AccountModelView()
    
    var body: some View {
        
        VStack {
            ZStack (alignment: .bottom) {
                Image("AccountBackground")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                Image("TurtleSep")
                    .resizable()
                    .frame(width: imageWidth, height: imageWidth)
                    .clipShape(RoundedRectangle(cornerRadius: 100))
                    .overlay(
                        RoundedRectangle(cornerRadius: 100)
                            .stroke(Color.white, lineWidth: 5)
                    )
                    .offset(y: imageWidth / 2)
                
            }
            .frame(height: 200)
            
            VStack {
                HStack {
                    Text(accountInformation.account.firstName)
                    Text(accountInformation.account.lastName)
                        .textCase(.uppercase)
                }
                .bold()
                .font(.title)
                
                Badge(
                    color: accountInformation.account.type.getColorByAccountType(),
                    content: accountInformation.account.type.rawValue,
                    textCase: .uppercase
                )
                
            }
            .padding(.top, 3/4 * imageWidth)
            
            Spacer()
            
            
        }
        
        
    }
}

#Preview {
    AccountPage()
}
