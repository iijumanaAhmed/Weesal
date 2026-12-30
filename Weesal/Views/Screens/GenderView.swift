import SwiftUI

// MARK: - اختيار الجنس
struct GenderView: View {
    @State var selected: Gender?
    @State private var goToBody = false
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 180) {
                Text("اختر الجنس")
                    .font(.weesal(AppFonts.largeTitle))
                    .foregroundStyle(Color.primaryText)
                
                HStack(spacing: 16) {          // عربي: الأول يطلع يمين
                    card(.male, title: "ذكر", image: "maleCard")
                    card(.female, title: "أنثى", image: "femaleCard")
                }
                
                Spacer()
            }
            .padding(24)
            .padding(.top, 40)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                ZStack {
                    Color.primaryColor
                    Blob(color: Color.secondaryColor, size: 260, x: -150, y: -420)
                    Blob(color: Color.accentColor.opacity(0.85), size: 240, x: 170, y: 390)
                }
                .environment(\.layoutDirection, .leftToRight)
                .ignoresSafeArea()
            }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(isPresented: $goToBody) {
                MainView(gender: selected ?? .male)
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
    
    // بطاقة الاختيار
    private func card(_ gender: Gender, title: String, image: String) -> some View {
        let isSelected = selected == gender
        
        return Button {
            selected = gender
            Task {
                try? await Task.sleep(for: .seconds(0.4))  // عشان تبان علامة الصح
                goToBody = true
            }
        } label: {
            VStack(spacing: 10) {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 120)
                Text(title)
                    .font(.weesal(AppFonts.title3))
                    .foregroundStyle(Color.primaryText)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(isSelected ? Color.selectedBackground : .white,
                        in: RoundedRectangle(cornerRadius: 16))
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isSelected ? Color.secondaryColor : Color.borderGray, lineWidth: 2)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    GenderView()
}
