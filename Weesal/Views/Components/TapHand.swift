import SwiftUI

// MARK: - مؤشر اليد اللي يضغط
struct TapHand: View {
    var body: some View {
        Image(systemName: "hand.point.up.left.fill")
            .font(.system(size: 44))
            .foregroundStyle(Color(hex: "2A8E9D"))
            .flipsForRightToLeftLayoutDirection(true)
        // المراحل: 0 بعيدة ← 1 تضغط ← 2 موجة اللمس
            .phaseAnimator([0, 1, 2]) { hand, phase in
                hand
                    .scaleEffect(phase == 1 ? 0.9 : 1, anchor: .topLeading)
                    .background(alignment: .topLeading) {
                        Circle()
                            .stroke(Color(hex: "2A8E9D"), lineWidth: 2)
                            .frame(width: 30, height: 30)
                            .scaleEffect(phase == 2 ? 1.6 : 0.4)
                            .opacity(phase == 1 ? 0.7 : 0)
                            .offset(x: -8, y: -8)
                    }
                    .offset(x: phase == 0 ? 12 : 0, y: phase == 0 ? 12 : 0)
            } animation: { phase in
                switch phase {
                case 1: .smooth(duration: 0.7)  // تقرب بهدوء
                case 2: .easeOut(duration: 0.6) // الموجة تنتشر
                default: .smooth(duration: 0.8) // ترجع
                }
            }
            .allowsHitTesting(false) // عشان ما تمنع الضغط على الزر
            .accessibilityHidden(true)
    }
}
