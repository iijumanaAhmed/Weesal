import SwiftUI

enum Number {
    static func forLevel(_ levels: Int) -> [Int] {
        levels <= 5 ? [levels] : [levels - 5, 5]
    }
}

// MARK: - بطاقة الكف والرقم (شدة الألم وعدد الأيام)
struct FaceCard: View {
    let faces: [Int]
    let number: String
    let foreground: Color
    let background: Color
    
    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                ForEach(faces, id: \.self) { level in
                    Image("face\(level)")
                        .resizable()
                        .scaledToFit()
                }
            }
            .frame(height: 100)

        }
        .foregroundStyle(foreground)
        .frame(width: 236, height: 170)
        .background(background, in: .rect(cornerRadius: 12))
        .padding(16)
        .background(.white, in: .rect(cornerRadius: 18))
        .shadow(color: .black.opacity(0.12), radius: 8, y: 3)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(number)
    }
}

#Preview {
    FaceCard(faces: [2], number: "+٧", foreground: .secondaryColor, background: .secondaryColorLight)
}
