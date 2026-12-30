import SwiftUI
import SwiftData

// MARK: - الشاشة الرئيسية: تبويب الجسم وتبويب التقارير
struct MainView: View {
    let gender: Gender
    @State private var tab: AppTab = .body
    @State private var navigationPath = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack(alignment: .bottomTrailing) {

                switch tab {
                case .body:
                    BodyView(gender: gender) { report in
                        tab = .reports
                        navigationPath.append(report)
                    }

                case .reports:
                    ReportsView(selected: gender)
                }

                WeesalTabBar(selection: $tab)
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 8)
                
            }
            .environment(\.layoutDirection, .rightToLeft)
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: Report.self) { report in
                ReportDetailView(report: report)
            }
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
