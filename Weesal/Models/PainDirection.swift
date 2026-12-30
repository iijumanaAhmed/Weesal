import Foundation

// MARK: - مكان الألم داخل المنطقة (مثل: وسط الصدر)
struct PainDirection: Identifiable, Hashable {
    let id: String      // اسم الصورة في Assets/Directions
    let title: String   // الاسم اللي يطلع في التقرير
}

extension BodyPart {
    // الترتيب مثل سكتش (يبدأ من اليمين). المناطق اللي ما لها اختيارات تتخطى الخطوة
    var directions: [PainDirection] {
        switch self {
        case .head:
            [PainDirection(id: "head_right_temple", title: "الصدغ الأيمن"),
             PainDirection(id: "head_back", title: "مؤخرة الرأس"),
             PainDirection(id: "head_top", title: "أعلى الرأس"),
             PainDirection(id: "head_left_temple", title: "الصدغ الأيسر")]
        case .chest:
            [PainDirection(id: "chest_right", title: "الصدر الأيمن"),
             PainDirection(id: "chest_left", title: "الصدر الأيسر"),
             PainDirection(id: "chest_center", title: "وسط الصدر")]
        case .abdomen:
            [PainDirection(id: "abdomen_right", title: "البطن الأيمن"),
             PainDirection(id: "abdomen_left", title: "البطن الأيسر"),
             PainDirection(id: "abdomen_center", title: "وسط البطن"),
             PainDirection(id: "abdomen_lower", title: "أسفل البطن")]
        case .back:
            [PainDirection(id: "back_lower", title: "أسفل الظهر"),
             PainDirection(id: "back_middle", title: "وسط الظهر"),
             PainDirection(id: "back_upper", title: "أعلى الظهر")]
        case .ear, .nose, .throat:
            []
        }
    }
}
