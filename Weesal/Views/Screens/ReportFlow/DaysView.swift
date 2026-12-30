import SwiftUI

// MARK: - عدد أيام الألم (من ١ إلى ٧، و٧ = ٧ أو أكثر)
struct DaysView: View {
    @Binding var days: Int
    private var step: String = "painDays"

    var body: some View {
        VStack(spacing: 24) {
            SignVideo(name: "painDays")
            HandCard(hands: Hands.forDays(days), number: days == 7 ? "+٧" : days.arabicDigits,
                     foreground: .secondaryColor, background: .secondaryColorLight)
            
            VStack(spacing: 0) {
                StepSlider(step: step, value: $days, count: 7, gap: 48,
                           accessibilityText: days == 7 ? "عدد الأيام 7 أو أكثر" : "عدد الأيام \(days)")
                HStack {
                    Image(systemName: "sun.max.fill")
                    Spacer()
                    Image(systemName: "sun.max.fill")
                }
                .font(.title3)
                .foregroundStyle(Color.accentColor)
                .frame(width: 312)
                .accessibilityHidden(true)
            }
            
            Spacer()
        }
    }
}

#Preview {
    @Previewable @State var days = 1
    DaysView(days: $days)
        .padding()
        .environment(\.layoutDirection, .rightToLeft)
}
