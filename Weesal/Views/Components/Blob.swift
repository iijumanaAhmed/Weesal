import SwiftUI

// MARK: - فقاعة ناعمة للخلفية
struct Blob: View {
    let color: Color
    let size: CGFloat
    let x: CGFloat
    let y: CGFloat
    
    var body: some View {
        Circle().fill(color)
            .frame(width: size, height: size)
            .blur(radius: 40)
            .offset(x: x, y: y)
    }
}
