import SwiftUI

// MARK: - نقطة ألم على صورة الجسم (المقاسات والألوان من سكتش)
// x و y مكان النقطة كنسبة من صورة الجسم (0 إلى 1)
struct PainPoint: Identifiable {
    let area: BodyPart
    let x: CGFloat
    let y: CGFloat
    let color: Color            // لون النقطة والإطار المنقط
    let fill: Color             // لون التظليل
    var zone: CGSize? = nil     // مقاس التظليل كنسبة من الصورة (فاضي = دائرة صغيرة)
    var id: BodyPart { area }
    
    // المناطق الكبيرة نقطتها أكبر
    var markerSize: CGFloat { (zone?.height ?? 0) > 0.1 ? 19 : 13 }
}

extension PainPoint {
    static let front = [
        PainPoint(area: .head, x: 0.476, y: 0.050,
                  color: Color(hex: "E7A93A"), fill: Color(hex: "FEEA9C"), zone: CGSize(width: 0.296, height: 0.048)),
        PainPoint(area: .nose, x: 0.476, y: 0.116,
                  color: Color(hex: "EE1919"), fill: Color(hex: "EDF5EB")),
        PainPoint(area: .ear, x: 0.661, y: 0.102,
                  color: Color(hex: "61B560"), fill: Color(hex: "FEDDE1")),
        PainPoint(area: .throat, x: 0.505, y: 0.203,
                  color: Color(hex: "E9693B"), fill: Color(hex: "FEBDA4"), zone: CGSize(width: 0.259, height: 0.044)),
        PainPoint(area: .chest, x: 0.500, y: 0.292,
                  color: Color(hex: "5C8FBF"), fill: Color(hex: "D7E0F1"), zone: CGSize(width: 0.550, height: 0.133)),
        PainPoint(area: .abdomen, x: 0.504, y: 0.420,
                  color: Color(hex: "9E6FCD"), fill: Color(hex: "E6C8F2"), zone: CGSize(width: 0.434, height: 0.114))
    ]
    
    static let back = [
        PainPoint(area: .back, x: 0.503, y: 0.344,
                  color: Color(hex: "1E707E"), fill: Color(hex: "9CD6DA"), zone: CGSize(width: 0.532, height: 0.258))
    ]
    
    // نقطة منطقة معينة (للتقارير)
    static func point(for area: BodyPart) -> PainPoint? {
        (front + back).first { $0.area == area }
    }
}
