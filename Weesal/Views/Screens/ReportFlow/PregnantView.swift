import SwiftUI

// MARK: - هل أنتِ حامل؟ (آخر خطوة — للأنثى بس)
struct PregnantView: View {
    @Binding var answer: PregnancyAnswer?     // فاضي لين تختار
    
    var body: some View {
        VStack(spacing: 24) {
            SignVideo(name: "pregnant")
            HStack(spacing: 8) {
                ForEach(PregnancyAnswer.allCases) { item in
                    SelectableCard(isSelected: answer == item) {
                        answer = item
                    } content: {
                        VStack(spacing: 4) {
                            Text(item.rawValue)
                                .font(.subheadline.bold())
                                .foregroundStyle(Color.primaryText)
                                .padding(.top, 10)
                            Image(item.image)
                                .resizable()
                                .scaledToFit()
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .accessibilityLabel(item.rawValue)
                }
            }
            Spacer()
        }
    }
}

#Preview {
    @Previewable @State var answer: PregnancyAnswer?
    PregnantView(answer: $answer)
        .padding()
        .environment(\.layoutDirection, .rightToLeft)
}
