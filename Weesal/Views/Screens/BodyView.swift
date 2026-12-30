import SwiftUI
import SwiftData

// MARK: - وين الألم؟ (الجسم قدام وورا)
struct BodyView: View {
    let gender: Gender
    
    @State private var showBack = false
    @State private var selectedPoint: PainPoint?
    @State private var pendingReport: Report?
    @State private var selectedReport: Report?
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 165) {
                Text("وين الألم؟")
                    .font(.weesal(AppFonts.largeTitle))
                    .foregroundStyle(Color.primaryText)

                SignVideoButton(videoName: "painQuestion")
            }

            BodyFigure(
                gender: gender,
                showBack: showBack,
                points: showBack ? PainPoint.back : PainPoint.front
            ) { point in
                selectedPoint = point
            }
            .frame(maxHeight: .infinity)

            Button {
                withAnimation {
                    showBack.toggle()
                }
            } label: {
                Image(systemName: "arrow.triangle.2.circlepath")
                    .font(.title3)
                    .foregroundStyle(Color.primaryText)
                    .padding(12)
                    .background(.white, in: Circle())
                    .shadow(color: .black.opacity(0.08), radius: 6)
            }
            .accessibilityLabel(showBack ? "اعرض الجسم من قدام" : "اعرض الجسم من ورا")
        }
        .padding(.horizontal, 24)
        .padding(.top, 40)
        .padding(.bottom, 90)
        .background {
            ZStack {
                Color.primaryColor
                Blob(color: Color.secondaryColor.opacity(0.6), size: 240, x: 200, y: -280)
                Blob(color: Color.accentColor, size: 180, x: -220, y: 360)
            }
            .environment(\.layoutDirection, .leftToRight)
            .ignoresSafeArea()
        }
        .navigationDestination(item: $selectedReport) { report in
            ReportDetailView(report: report)
        }
        .sheet(
            item: $selectedPoint,
            onDismiss: {
                if let report = pendingReport {
                    selectedReport = report
                    pendingReport = nil
                }
            }
        ) { point in
            ReportFlowView(area: point.area, gender: gender) { report in
                pendingReport = report
            }
        }
    }
}

#Preview {
    BodyView(gender: .female)
        .environment(\.layoutDirection, .rightToLeft)
        .modelContainer(for: Report.self, inMemory: true)
}
