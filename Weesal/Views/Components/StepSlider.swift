import SwiftUI

// MARK: - سلايدر بنقاط (شدة الألم ١-٥ وعدد الأيام ١-٧)
// رقم ١ على اليمين وآخر رقم على اليسار
struct StepSlider: View {
    var step: String
    @Binding var value: Int
    let count: Int                 // عدد النقاط
    let gap: CGFloat               // المسافة بين كل نقطة والثانية
    var color: Color = .accentColor
    let accessibilityText: String
    
    private var trackWidth: CGFloat { gap * CGFloat(count - 1) }
    private var width: CGFloat { trackWidth + 32 }
    private var middle: CGFloat { CGFloat(count + 1) / 2 }
    
    //    let hands: [Int]          // أرقام صور الكفوف (hand1 ... hand5)
    
    var body: some View {
        
        if step == "painLevel" {
            ZStack {
                // الخط الرمادي
                Capsule()
                    .fill(Color.borderGray)
                    .frame(width: trackWidth, height: 6)
                
                // الخط الملوّن
                Capsule()
                    .fill(color)
                    .frame(width: gap * CGFloat(value - 1), height: 6)
                    .offset(x: gap * CGFloat(count - value) / 2)
                
                // النقاط
                ForEach(1...count, id: \.self) { item in
                    Circle()
                        .fill(item <= value ? color : Color.borderGray)
                        .frame(width: 12, height: 12)
                        .offset(x: position(of: item))
                }
                
                // الدائرة اللي تنسحب
                Circle()
                    .fill(.white)
                    .frame(width: 30, height: 30)
                    .shadow(color: .black.opacity(0.2), radius: 4, y: 2)
                    .offset(x: position(of: value))
                
                Image("hand\(value)")
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 28, height: 28)
                    .offset(x: position(of: value),
                            y: -36)
                
            }
            .frame(width: width, height: 70)
            .contentShape(.rect)
            .gesture(
                DragGesture(minimumDistance: 0).onChanged { drag in
                    let steps = ((drag.location.x - width / 2) / gap).rounded()
                    value = min(max(Int(middle - steps), 1), count)
                }
            )
            .environment(\.layoutDirection, .leftToRight)
            .accessibilityRepresentation {
                Stepper(accessibilityText, value: $value, in: 1...count)
            }
        }
        else if step == "painDays" {
            ZStack {
                // الخط الرمادي
                Capsule()
                    .fill(Color.borderGray)
                    .frame(width: trackWidth, height: 6)
                
                // الخط الملوّن
                Capsule()
                    .fill(Color.secondaryColor)
                    .frame(width: gap * CGFloat(value - 1), height: 6)
                    .offset(x: gap * CGFloat(count - value) / 2)
                
                // النقاط
                ForEach(1...count, id: \.self) { item in
                    Circle()
                        .fill(item <= value ? Color.secondaryColor : Color.borderGray)
                        .frame(width: 12, height: 12)
                        .offset(x: position(of: item))
                }
                
                // الدائرة اللي تنسحب
                Circle()
                    .fill(.white)
                    .frame(width: 30, height: 30)
                    .shadow(color: .black.opacity(0.2), radius: 4, y: 2)
                    .offset(x: position(of: value))
            }
            .frame(width: width, height: 44)
            .contentShape(.rect)
            .gesture(
                DragGesture(minimumDistance: 0).onChanged { drag in
                    let steps = ((drag.location.x - width / 2) / gap).rounded()
                    value = min(max(Int(middle - steps), 1), count)
                }
            )
            .environment(\.layoutDirection, .leftToRight)
            .accessibilityRepresentation {
                Stepper(accessibilityText, value: $value, in: 1...count)
            }
        }
    }
    
    private func position(of item: Int) -> CGFloat {
        (middle - CGFloat(item)) * gap
    }
}

#Preview {
    @Previewable @State var value = 2
    StepSlider(step: "painLevel", value: $value, count: 5, gap: 52, accessibilityText: "شدة الألم")
}
