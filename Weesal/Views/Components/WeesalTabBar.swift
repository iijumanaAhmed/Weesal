import SwiftUI

// MARK: - التبويبات
enum AppTab {
    case body, reports
}

// MARK: - الشريط السفلي (الجسم / التقارير)
struct WeesalTabBar: View {
    @Binding var selection: AppTab
    
    var body: some View {
        HStack {
            item(.body, title: "الجسم", icon: "figure.stand")
            item(.reports, title: "التقارير", icon: "list.clipboard")
        }
        .padding(6)
        .frame(width: 240)
        .background(.white, in: Capsule())
        .shadow(color: .black.opacity(0.06), radius: 8, y: 2)
    }
    
    private func item(_ tab: AppTab, title: String, icon: String) -> some View {
        let isSelected = selection == tab
        
        return Button {
            selection = tab
        } label: {
            VStack(spacing: 2) {
                Image(systemName: icon)
                Text(title).font(.weesal(AppFonts.caption))
            }
            .foregroundStyle(Color.secondaryColor)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(isSelected ? Color.secondaryColor.opacity(0.1) : .clear, in: Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    @Previewable @State var tab = AppTab.body
    WeesalTabBar(selection: $tab)
        .environment(\.layoutDirection, .rightToLeft)
}
