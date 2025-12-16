import SwiftUI

enum AccountType: String {
    case ADMIN = "Admin"
    case REGULAR = "Regular"
    
    func getColorByAccountType () -> Color {
        switch(self) {
            case .ADMIN:
                return .orange
            case .REGULAR:
                return .primary
        }
    }
    
}

struct Account {
    var firstName: String
    var lastName: String
    var type: AccountType
}
