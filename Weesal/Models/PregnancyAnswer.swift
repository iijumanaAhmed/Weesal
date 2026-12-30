import Foundation

// MARK: - إجابات سؤال الحمل
enum PregnancyAnswer: String, CaseIterable, Identifiable {
    case yes = "نعم"
    case no = "لا"
    case unknown = "لا أعرف"
    
    var id: Self { self }
    
    var image: String {
        switch self {
        case .yes: "pregnantYes"
        case .no: "pregnantNo"
        case .unknown: "pregnantUnknown"
        }
    }
}
