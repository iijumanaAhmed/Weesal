import Foundation

// MARK: - تنسيق الأرقام والتواريخ بالعربي
extension Int {
    // 12 ← ١٢
    var arabicDigits: String {
        let digits = Array("٠١٢٣٤٥٦٧٨٩")
        return String(String(self).map { $0.wholeNumberValue.map { digits[$0] } ?? $0 })
    }
}

enum Format {
    // ١ يوم / ٢ يومين / ٣ أيام / +٧ أيام
    static func days(_ days: Int) -> String {
        switch days {
        case 1: "١ يوم"
        case 2: "٢ يومين"
        case 7...: "+٧ أيام"
        default: "\(days.arabicDigits) أيام"
        }
    }
    
    // ٢٠ ديسمبر
    static func shortDate(_ date: Date) -> String {
        date.formatted(.dateTime.day().month(.wide).locale(arabic))
    }
    
    // ٢٠ ديسمبر ٢٠٢٦
    static func longDate(_ date: Date) -> String {
        date.formatted(.dateTime.day().month(.wide).year().locale(arabic))
    }
    
    private static let arabic = Locale(identifier: "ar")
}
