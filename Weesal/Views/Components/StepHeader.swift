import SwiftUI

// MARK: - رأس خطوات الشيت: رجوع، العنوان، التالي/إنهاء، ونقاط التقدم
struct StepHeader: View {
    let title: String
    let step: Int
    let totalSteps: Int
    let isFirstStep: Bool
    let isLastStep: Bool
    let canContinue: Bool
    let onBack: () -> Void
    let onNext: () -> Void
    
    var body: some View {
        VStack(spacing: 4) {
            HStack {
                // أول خطوة إغلاق (x) وبعدها رجوع، والاثنين بدون لون
                CircleButton(icon: isFirstStep ? "xmark" : "chevron.backward",
                             label: isFirstStep ? "إغلاق" : "رجوع",
                             color: .secondaryColorLight,
                             iconColor: .primaryText,
                             action: onBack)
                Spacer()
                Text(title)
                    .font(.weesal(AppFonts.title2))
                    .foregroundStyle(Color.primaryText)
                Spacer()
                // بدون لون لين يختار، بعدها أصفر (وآخر خطوة زر صح)
                CircleButton(icon: isLastStep ? "checkmark" : "chevron.forward",
                             label: isLastStep ? "إنهاء" : "التالي",
                             color: canContinue ? .accentColor : .trackGray,
                             action: onNext)
                .disabled(!canContinue)
                .animation(.easeInOut(duration: 0.2), value: canContinue)
            }
            
            HStack(spacing: 10) {
                ForEach(1...totalSteps, id: \.self) { index in
                    if index < step {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 14))
                            .foregroundStyle(.white, Color.secondaryColor)
                            .transition(.scale.combined(with: .opacity))
                    } else {
                        Circle()
                            .fill(index <= step ? Color.secondaryColor : Color.trackGray)
                            .frame(width: index == step ? 16 : 14)
                    }
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("الخطوة \(step) من \(totalSteps)")
        }
    }
}

#Preview {
    StepHeader(title: "الرأس", step: 2, totalSteps: 5, isFirstStep: false, isLastStep: false,
               canContinue: true, onBack: {}, onNext: {})
    .padding()
    .environment(\.layoutDirection, .rightToLeft)
}
