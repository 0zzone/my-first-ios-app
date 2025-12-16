import SwiftUI
import Combine

class AccountModelView: ObservableObject {
    
    @Published var account: Account = Account(
        firstName: "Mattéo",
        lastName: "Bonnet",
        type: AccountType.ADMIN
    )
}
