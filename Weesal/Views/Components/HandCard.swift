import SwiftUI

// MARK: - الكفوف حسب عدد الأيام
// 1-5 كف وحدة، 6 = كف 1 وكف 5، و7 = كف 2 وكف 5 (الخمسة على اليسار)
enum Hands {
    static func forDays(_ days: Int) -> [Int] {
        days <= 5 ? [days] : [days - 5, 5]
    }
}

// MARK: - بطاقة الكف والرقم (شدة الألم وعدد الأيام)
struct HandCard: View {
    let hands: [Int]          // أرقام صور الكفوف (hand1 ... hand5)
    let number: String        // الرقم بالعربي
    let foreground: Color
    let background: Color
    
    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                ForEach(hands, id: \.self) { hand in
                    Image("hand\(hand)")
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                }
            }
            .frame(height: 100)
            
            Text(number == "١" ?  "يوم واحد" : (number == "٢" ? "يومين" : "\(number) أيام"))
                .font(.title.bold())
                .environment(\.layoutDirection, .leftToRight)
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
    HandCard(hands: [2, 5], number: "٧", foreground: .secondaryColor, background: .secondaryColorLight)
}
