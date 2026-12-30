import Foundation

// MARK: - العرض
struct Symptom: Identifiable, Hashable {
    let id: String          // اسم صورة الكاركتر في Assets (بمقاس الكرت من سكتش)
    let title: String       // الاسم اللي فوق الكرت
}

// MARK: - كل الأعراض (كل عرض مكتوب مرة وحدة بس)
extension Symptom {
    // الرأس
    static let headache          = Symptom(id: "headache", title: "صداع")
    static let dizziness         = Symptom(id: "dizziness", title: "دوخة")
    static let nausea            = Symptom(id: "nausea", title: "غثيان")
    static let blurryVision      = Symptom(id: "blurry_vision", title: "زغللة العين")
    static let earRinging        = Symptom(id: "ear_ringing", title: "طنين الأذن")
    static let headHeaviness     = Symptom(id: "head_heaviness", title: "ثقل الرأس")
    static let sinusPressure     = Symptom(id: "sinus_pressure", title: "ضغط الجيوب")
    static let lossOfBalance     = Symptom(id: "loss_of_balance", title: "فقدان التوازن")
    static let lightSensitivity  = Symptom(id: "light_sensitivity", title: "حساسية للضوء")
    static let mentalFog         = Symptom(id: "mental_fog", title: "تشوش ذهني")
    
    // الصدر
    static let bloodyPhlegm      = Symptom(id: "bloody_phlegm", title: "بلغم دم")
    static let shortnessOfBreath = Symptom(id: "shortness_of_breath", title: "ضيق تنفس")
    static let chestPain         = Symptom(id: "chest_pain", title: "ألم الصدر")
    static let dryCough          = Symptom(id: "dry_cough", title: "سعال جاف")
    static let fatigue           = Symptom(id: "fatigue", title: "تعب وإرهاق")
    static let runnyNose         = Symptom(id: "runny_nose", title: "سيلان الأنف")
    static let fever             = Symptom(id: "fever", title: "حرارة")
    static let nightSweats       = Symptom(id: "night_sweats", title: "تعرق ليلي")
    
    // البطن
    static let vomiting          = Symptom(id: "vomiting", title: "قيء")
    static let constipation      = Symptom(id: "constipation", title: "إمساك")
    static let lossOfAppetite    = Symptom(id: "loss_of_appetite", title: "فقدان الشهية")
    static let diarrhea          = Symptom(id: "diarrhea", title: "إسهال")
    
    // الظهر
    static let painRadiatingLeg  = Symptom(id: "pain_radiating_leg", title: "ألم ممتد للساق")
    static let painWhenStanding  = Symptom(id: "pain_when_standing", title: "ألم عند القيام")
    
    // الأذن
    static let earPain           = Symptom(id: "ear_pain", title: "ألم في الأذن")
    
    // الأنف
    static let nosebleed         = Symptom(id: "nosebleed", title: "نزيف الأنف")
    static let nasalCongestion   = Symptom(id: "nasal_congestion", title: "انسداد الأنف")
    static let sneezing          = Symptom(id: "sneezing", title: "عطاس مستمر")
    
    // الحنجرة
    static let painfulSwallowing = Symptom(id: "painful_swallowing", title: "ألم عند البلع")
    static let swollenTonsils    = Symptom(id: "swollen_tonsils", title: "تضخم اللوزتين")
    static let throatLump        = Symptom(id: "throat_lump", title: "إحساس بكتلة في الحلق")
}
