import Foundation

// MARK: - مناطق الجسم (الاسم العربي = عنوان الشاشة)
enum BodyPart: String, CaseIterable, Identifiable {
    case head = "الرأس"
    case ear = "الأذن"
    case nose = "الأنف"
    case throat = "الحنجرة"
    case abdomen = "البطن"
    case back = "الظهر"
    case chest = "الصدر"
    
    var id: Self { self }
    
    // أعراض كل منطقة بالترتيب اللي في سكتش (يبدأ من اليمين)
    var symptoms: [Symptom] {
        switch self {
        case .head:
            [.headache, .dizziness, .nausea, .blurryVision, .earRinging,
             .headHeaviness, .sinusPressure, .lossOfBalance, .lightSensitivity, .mentalFog]
        case .chest:
            [.bloodyPhlegm, .shortnessOfBreath, .chestPain, .dryCough,
             .fatigue, .runnyNose, .fever, .nightSweats]
        case .abdomen:
            [.vomiting, .constipation, .lossOfAppetite, .diarrhea, .nausea, .fever]
        case .back:
            [.painRadiatingLeg, .painWhenStanding, .diarrhea, .fever, .dizziness]
        case .ear:
            [.earPain, .earRinging, .dizziness, .fever, .dryCough]
        case .nose:
            [.nosebleed, .nasalCongestion, .sneezing, .fever, .dryCough, .dizziness]
        case .throat:
            [.painfulSwallowing, .swollenTonsils, .throatLump, .fever, .dryCough, .dizziness]
        }
    }
}
