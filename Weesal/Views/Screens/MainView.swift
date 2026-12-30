import SwiftUI
import SwiftData

// MARK: - الشاشة الرئيسية: تبويب الجسم وتبويب التقارير
struct MainView: View {
    let gender: Gender
    
    @State private var tab: AppTab = .body
    
    var body: some View {
        ZStack(alignment: .bottom) {
            switch tab {
            case .body: BodyView(gender: gender)
            case .reports: ReportsView(selected: gender)
            }
            
            WeesalTabBar(selection: $tab)
                .padding(.bottom, 8)
        }
        .toolbar(.hidden, for: .navigationBar)
        .navigationDestination(for: Report.self) { report in
            ReportDetailView(report: report)
        }
    }
}

#Preview {
    NavigationStack {
        MainView(gender: .female)
    }
    .environment(\.layoutDirection, .rightToLeft)
    .modelContainer(for: Report.self, inMemory: true)
}
