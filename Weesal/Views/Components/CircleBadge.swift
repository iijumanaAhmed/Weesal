import SwiftUI

// MARK: - دائرة ملوّنة فيها رقم أو أيقونة (الشدة والمدة في التقارير)
struct CircleBadge<Content: View>: View {
    let color: Color
    var size: CGFloat = 36
    @ViewBuilder let content: Content
    
    var body: some View {
        content
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(color, in: .circle)
    }
}

// شدة الألم: الرقم بلون الدرجة
struct LevelBadge: View {
    let level: Int
    var size: CGFloat = 36
    
    var body: some View {
        CircleBadge(color: Color.painLevels[level - 1], size: size) {
            HStack(spacing: 1) {
                ForEach(Hands.forDays(level), id: \.self) { hand in
                    Image("hand\(hand)")
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                }
            }
            .padding(size * 0.2)
            .environment(\.layoutDirection, .rightToLeft)

        }
        .accessibilityLabel("الشدة \(level) من 5")
    }
}

// المدة: كف (أو كفين) بعدد الأيام في دائرة تركوازية
struct DaysBadge: View {
    let days: Int
    var size: CGFloat = 36
    
    var body: some View {
        CircleBadge(color: .secondaryColor, size: size) {
            HStack(spacing: 1) {
                ForEach(Hands.forDays(days), id: \.self) { hand in
                    Image("hand\(hand)")
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                }
            }
            .padding(size * 0.2)
            .environment(\.layoutDirection, .rightToLeft)
        }
        .accessibilityHidden(true)
    }
}

#Preview {
    HStack {
        LevelBadge(level: 5)
        DaysBadge(days: 4)
    }
}
