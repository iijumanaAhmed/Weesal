import Foundation
import SwiftData

// MARK: - التقرير: الشي الوحيد اللي ينحفظ في SwiftData
// كل اللي يدخله المستخدم عشان يطلع في صفحة التقارير
@Model
final class Report {
    var date: Date
    var gender: String          // Gender.rawValue
    var bodyPart: String        // BodyPart.rawValue
    var painDirection: String?  // PainDirection.id (المناطق اللي لها اتجاه بس)
    var painLevel: Int          // ١ إلى ٥
    var symptomIDs: [String]    // أسماء صور الأعراض المختارة
    var days: Int               // ١ إلى ٧ (٧ = ٧ أو أكثر)
    var pregnancy: String?      // PregnancyAnswer.rawValue (للأنثى بس)
    
    init(gender: Gender,
         bodyPart: BodyPart,
         painDirection: PainDirection?,
         painLevel: Int,
         symptomIDs: [String],
         days: Int,
         pregnancy: PregnancyAnswer?,
         date: Date = .now) {
        self.date = date
        self.gender = gender.rawValue
        self.bodyPart = bodyPart.rawValue
        self.painDirection = painDirection?.id
        self.painLevel = painLevel
        self.symptomIDs = symptomIDs
        self.days = days
        self.pregnancy = pregnancy?.rawValue
    }
}

// MARK: - يرجّع القيم المحفوظة لأنواعها عشان العرض
extension Report {
    var genderValue: Gender { Gender(rawValue: gender) ?? .male }
    var area: BodyPart { BodyPart(rawValue: bodyPart) ?? .head }
    var direction: PainDirection? { area.directions.first { $0.id == painDirection } }
    var symptoms: [Symptom] { area.symptoms.filter { symptomIDs.contains($0.id) } }
    var pregnancyAnswer: PregnancyAnswer? { pregnancy.flatMap(PregnancyAnswer.init(rawValue:)) }
}

extension Date {
    var arabicFormatted: String {
        let formatter = DateFormatter()

        formatter.locale = Locale(identifier: "ar_SA")
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.dateStyle = .long
        formatter.timeStyle = .none

        return formatter.string(from: self)
    }
}
