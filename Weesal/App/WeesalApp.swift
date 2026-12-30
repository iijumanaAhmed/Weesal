import SwiftUI
import SwiftData

@main
struct WeesalApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: Report.self) // قاعدة بيانات التقارير
    }
}

// يعرض السبلاش وبعدها صفحة اختيار الجنس
struct RootView: View {
    @State private var showSplash = true
    
    var body: some View {
        if showSplash {
            SplashScreen {
                withAnimation(.easeInOut(duration: 0.6)) { showSplash = false }
            }
        } else {
            GenderView()
        }
    }
}
