import SwiftUI

// MARK: - شدة الألم (من ١ إلى ٥)
struct PainLevelView: View {
    @Binding var level: Int
    private var step: String = "painLevel"
    
    private var color: Color { Color.painLevels[level - 1] }
    
    var body: some View {
        VStack(spacing: 24) {
            SignVideo(name: "painLevel")
            VStack(spacing: 32) {
                FaceCard(faces: [level], number: level.arabicDigits,
                         foreground: .white, background: color)
                
                StepSlider(step: step, value: $level, count: 5, gap: 52, color: color,
                           accessibilityText: "شدة الألم \(level) من 5")
            }
        }
    }
}

#Preview {
    @Previewable @State var level = 1
    PainLevelView(level: $level)
        .padding()
        .environment(\.layoutDirection, .rightToLeft)
}
