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

struct RootView: View {
    @State private var showSplash = true
    
    @AppStorage("hasSelectedGender")
    private var hasSelectedGender = false
    
    @AppStorage("selectedGender")
    private var selectedGender = Gender.female.rawValue
    
    var body: some View {
        if showSplash {
            SplashScreen {
                withAnimation(.easeInOut(duration: 0.6)) { showSplash = false }
            }
        } else if hasSelectedGender {
            
            MainView(gender: Gender(rawValue: selectedGender) ?? .female)
            
        } else {
            
            GenderView { gender in
                selectedGender = gender.rawValue
                hasSelectedGender = true
            }
        }
    }
}
