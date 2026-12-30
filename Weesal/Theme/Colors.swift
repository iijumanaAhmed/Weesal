import SwiftUI

// MARK: - ألوان التطبيق
extension Color {
    static let primaryText = Color(hex: "053544")         // العناوين والأيقونات الغامقة
    static let secondaryText = Color(hex: "6B6B70")       // النصوص الثانوية
    static let primaryColor = Color(hex: "FFFCF6")        // خلفية الشاشات
    static let secondaryColor = Color(hex: "2A8E9D")      // التركوازي: الاختيار وعلامة الصح
    static let accentColor = Color(hex: "FFAF2D")         // البرتقالي: الأزرار والتقدم
    static let secondaryColorLight = Color(hex: "DCEBEE") // خلفية الفيديو والكروت الفاتحة
    static let selectedBackground = Color(hex: "EEF6F7")  // خلفية الكرت المختار
    static let borderGray = Color(hex: "E3E6E8")          // حدود الكروت وخط السلايدر
    static let trackGray = Color(hex: "D3DFE0")           // النقاط الفاضية وخط الفيديو
    static let alertRed = Color(hex: "D9443F")            // الحذف وعلامة "لا يوجد"
    
    // ألوان شدة الألم من ١ (أخضر) إلى ٥ (أحمر)
    static let painLevels = [
        Color(hex: "4CAF6D"),
        Color(hex: "A3C14A"),
        Color(hex: "F2C037"),
        Color(hex: "F08A3C"),
        alertRed
    ]
}

// MARK: - تحويل كود اللون (Hex) إلى Color
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        var rgbValue: UInt64 = 0
        scanner.scanHexInt64(&rgbValue)
        let r = Double((rgbValue & 0xFF0000) >> 16) / 255.0
        let g = Double((rgbValue & 0x00FF00) >> 8) / 255.0
        let b = Double(rgbValue & 0x0000FF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
