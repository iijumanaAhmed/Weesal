import SwiftUI
import CoreText

// MARK: - مقاسات الخطوط
enum AppFonts {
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

// MARK: - خط ثمانية (يسجّل ملفات الخط اللي في Resources/Fonts)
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
