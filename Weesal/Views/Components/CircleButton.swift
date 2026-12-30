import SwiftUI

// MARK: - الزر الدائري (رجوع / التالي / إنهاء)
struct CircleButton: View {
    let icon: String
    let label: String
    var color: Color = .accentColor
    var iconColor: Color = .white
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.title3.bold())
                .foregroundStyle(iconColor)
                .frame(width: 44, height: 44)
                .background(color, in: .circle)
        }
        .accessibilityLabel(label)
    }
}

#Preview {
    CircleButton(icon: "chevron.forward", label: "التالي") {}
}
