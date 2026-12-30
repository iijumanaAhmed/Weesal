import SwiftUI
import SwiftData

// MARK: - شيت خطوات الألم
// مكان الألم ← شدة الألم ← الأعراض ← عدد الأيام ← الحمل (للأنثى) ← حفظ التقرير
struct ReportFlowView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: ReportFlowViewModel
    
    var onReportSaved: (Report) -> Void
    
    init(
        area: BodyPart,
        gender: Gender,
        onReportSaved: @escaping (Report) -> Void
    ) {
        _viewModel = State(
            initialValue: ReportFlowViewModel(area: area, gender: gender)
        )
        self.onReportSaved = onReportSaved
    }
    
    var body: some View {
        VStack(spacing: 16) {
            StepHeader(title: viewModel.area.rawValue,
                       step: viewModel.stepNumber,
                       totalSteps: viewModel.steps.count,
                       isFirstStep: viewModel.isFirstStep,
                       isLastStep: viewModel.isLastStep,
                       canContinue: viewModel.canContinue,
                       onBack: goBack,
                       onNext: goNext)
            
            currentStep
        }
        .padding()
        .frame(maxHeight: .infinity, alignment: .top)
        .background(.white)
        .environment(\.layoutDirection, .rightToLeft)
        .presentationDragIndicator(.visible)
        .animation(.easeInOut, value: viewModel.step)
        
    }
    
    
    // الشاشة الحالية
    @ViewBuilder
    private var currentStep: some View {
        @Bindable var viewModel = viewModel
        switch viewModel.step {
        case .direction:
            PainDirectionView(directions: viewModel.area.directions, selected: $viewModel.direction)
        case .level:
            PainLevelView(level: $viewModel.level)
        case .symptoms:
            SymptomsView(symptoms: viewModel.area.symptoms, selectedIDs: $viewModel.symptomIDs)
        case .days:
            DaysView(days: $viewModel.days)
        case .pregnancy:
            PregnantView(answer: $viewModel.pregnancy)
        }
    }
    
    private func goBack() {
        if viewModel.isFirstStep {
            dismiss()
        } else {
            viewModel.goBack()
        }
    }
    
    private func goNext() {
        if viewModel.isLastStep {
            let report = viewModel.save(in: modelContext)
            
            onReportSaved(report)
            dismiss()
        } else {
            viewModel.goNext()
        }
    }
}


#Preview {
//    Color.primaryColor
//        .sheet(isPresented: .constant(true)) {
//            ReportFlowView(area: .head, gender: .female)
//        }
//        .modelContainer(for: Report.self, inMemory: true)
}
