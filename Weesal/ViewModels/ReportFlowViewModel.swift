import Foundation
import Observation
import SwiftData

// MARK: - يمسك خطوات الشيت وإجابات المستخدم ويحفظ التقرير
@Observable
final class ReportFlowViewModel {
    enum Step: CaseIterable {
        case direction, level, symptoms, days, pregnancy
    }
    
    let area: BodyPart
    let gender: Gender
    
    var step: Step
    var direction: PainDirection?
    var level = 1
    var symptomIDs: Set<String> = []
    var days = 1
    var pregnancy: PregnancyAnswer?
    
    init(area: BodyPart, gender: Gender) {
        self.area = area
        self.gender = gender
        self.step = area.directions.isEmpty ? .level : .direction
    }
    
    // مكان الألم للمناطق اللي لها اتجاهات، وسؤال الحمل للأنثى بس
    var steps: [Step] {
        Step.allCases.filter { step in
            switch step {
            case .direction: !area.directions.isEmpty
            case .pregnancy: gender == .female
            default: true
            }
        }
    }
    
    private var index: Int { steps.firstIndex(of: step) ?? 0 }
    var stepNumber: Int { index + 1 }
    var isFirstStep: Bool { index == 0 }
    var isLastStep: Bool { index == steps.count - 1 }
    
    // زر التالي / الإنهاء ما يشتغل لين يختار
    var canContinue: Bool {
        switch step {
        case .direction: direction != nil
        case .symptoms: !symptomIDs.isEmpty
        case .pregnancy: pregnancy != nil
        default: true
        }
    }
    
    func goNext() {
        guard !isLastStep else { return }
        step = steps[index + 1]
    }
    
    func goBack() {
        guard !isFirstStep else { return }
        step = steps[index - 1]
    }
    
    func save(in context: ModelContext) -> Report {
        let report = Report(
            gender: gender,
            bodyPart: area,
            painDirection: direction,
            painLevel: level,
            symptomIDs: area.symptoms.map(\.id).filter(symptomIDs.contains), // بنفس ترتيب الكروت
            days: days,
            pregnancy: gender == .female ? pregnancy : nil
        )
        context.insert(report)
        
        return report
    }
}
