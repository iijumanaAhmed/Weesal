
import SwiftUI
import CoreText

// App Colors
extension Color {
    static let primaryText = Color(hex: "053544")
    static let secondaryText = Color(hex: "6B6B70")
    static let primaryColor = Color(hex: "FFFCF6")
    static let secondaryColor = Color(hex: "2A8E9D")
    static let accentColor = Color(hex: "FFAF2D")
    static let secondaryColorLight = Color(hex: "DCEBEE")
    static let borderGray = Color(hex: "E3E6E8")
}

// مساعد لتحويل الأكواد الستينية (Hex) إلى ألوان في SwiftUI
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

// Typography Sizes
struct AppFonts {
    static let largeTitle: CGFloat = 32
    static let title1: CGFloat = 28
    static let title2: CGFloat = 22
    static let title3: CGFloat = 20
    static let headline: CGFloat = 17
    static let body: CGFloat = 17
    static let subheadline: CGFloat = 15
    static let footnote: CGFloat = 13
    static let caption: CGFloat = 12
}

// App Spacing
struct AppSpacing {
    static let statusBarHeight: CGFloat = 62
    static let topHeaderOffset: CGFloat = 56
    static let screenPadding: CGFloat = 20.0 // الهامش الجانبي للـ Grid (Offset 20px)
    static let small: CGFloat = 8 // المسافة بين الجولة والعنوان
    static let medium: CGFloat = 16
    static let large: CGFloat = 24
    static let extraLarge: CGFloat = 32
}

// MARK: - خط ثمانية (إضافة وصال)
let weesalFontName: String = {
    let files = (Bundle.main.urls(forResourcesWithExtension: "otf", subdirectory: nil) ?? [])
              + (Bundle.main.urls(forResourcesWithExtension: "ttf", subdirectory: nil) ?? [])
    var name = ""
    for url in files {
        CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        let list = CTFontManagerCreateFontDescriptorsFromURL(url as CFURL) as? [CTFontDescriptor] ?? []
        for item in list {
            if let found = CTFontDescriptorCopyAttribute(item, kCTFontNameAttribute) as? String {
                name = found
            }
        }
    }
    return name
}()

extension Font {
    static func weesal(_ size: CGFloat) -> Font { .custom(weesalFontName, size: size) }
}

// MARK: - فقاعة ناعمة للخلفية
struct Blob: View {
    let color: Color
    let size: CGFloat
    let x: CGFloat
    let y: CGFloat

    var body: some View {
        Circle().fill(color)
            .frame(width: size, height: size)
            .blur(radius: 40)
            .offset(x: x, y: y)
    }
}
