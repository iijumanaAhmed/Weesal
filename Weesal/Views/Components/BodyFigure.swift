import SwiftUI

// MARK: - صورة الجسم ونقاط الألم (صفحة الجسم + صور التقارير)
struct BodyFigure: View {
    let gender: Gender
    let showBack: Bool
    let points: [PainPoint]
    var onSelect: ((PainPoint) -> Void)? = nil   // فاضي = للعرض بس
    
    private var imageName: String {
        (gender == .male ? "male" : "female") + (showBack ? "Back" : "Front")
    }
    
    var body: some View {
        Color.clear
            .aspectRatio(133.0 / 361.0, contentMode: .fit)   // مقاس صورة الجسم
            .overlay {
                Image(imageName).resizable().scaledToFit()
            }
            .overlay {
                GeometryReader { geo in
                    ForEach(points) { point in
                        marker(point, in: geo.size)
                            .position(x: point.x * geo.size.width,
                                      y: point.y * geo.size.height)
                    }
                }
            }
            .environment(\.layoutDirection, .leftToRight)     // عشان النقاط ما تنعكس
    }
    
    private let dashed = StrokeStyle(lineWidth: 1.6, dash: [4.5])
    
    private func marker(_ point: PainPoint, in size: CGSize) -> some View {
        Button {
            onSelect?(point)
        } label: {
            ZStack {
                // التظليل: لون فاتح وإطار منقط
                if let zone = point.zone {
                    let width = zone.width * size.width
                    let height = zone.height * size.height
                    RoundedRectangle(cornerRadius: min(width, height) * 0.35)
                        .fill(point.fill)
                        .stroke(point.color, style: dashed)
                        .frame(width: width, height: height)
                } else {
                    Circle()
                        .fill(point.fill)
                        .stroke(point.color, style: dashed)
                        .frame(width: 15, height: 15)
                }
                
                // النقطة: دائرة شفافة بإطار ونقطة في النص
                let marker = point.zone == nil ? 11 : point.markerSize
                Circle()
                    .fill(.white.opacity(0.55))
                    .stroke(point.color, lineWidth: marker * 0.15)
                    .frame(width: marker, height: marker)
                Circle()
                    .fill(point.color)
                    .frame(width: marker * 0.53, height: marker * 0.53)
            }
            .frame(minWidth: 30, minHeight: 30)     // مساحة اللمس
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .allowsHitTesting(onSelect != nil)
        .accessibilityLabel(point.area.rawValue)
    }
}

// MARK: - جزء من الجسم مكبّر حول المنطقة (صور التقارير)
struct AreaPreview: View {
    let gender: Gender
    let area: BodyPart
    var zoom: CGFloat = 2.4          // كم مرة الجسم أطول من الإطار
    
    var body: some View {
        GeometryReader { geo in
            let point = PainPoint.point(for: area)
            let height = geo.size.height * zoom
            let width = height * 133 / 361
            let centerY = geo.size.height / 2 - (point?.y ?? 0.3) * height
            
            BodyFigure(gender: gender, showBack: area == .back, points: point.map { [$0] } ?? [])
                .frame(width: width, height: height)
                .offset(x: (geo.size.width - width) / 2,
                        y: min(0, max(geo.size.height - height, centerY)))
        }
        .clipped()
        .accessibilityHidden(true)
    }
}

#Preview {
    AreaPreview(gender: .female, area: .chest)
        .frame(width: 200, height: 220)
        .background(Color.primaryColor)
}
