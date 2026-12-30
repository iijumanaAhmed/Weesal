import SwiftUI

struct ReportCard: View {
    let report: Report
    
    var painColor: Color {
        switch report.painLevel {
        case 1: return Color("PainLevel1")
        case 2: return Color("PainLevel2")
        case 3: return Color("PainLevel3")
        case 4: return Color("PainLevel4")
        case 5: return Color("PainLevel5")
        default: return Color("BackgroundBlue")
        }
    }
    
    var body: some View {
        HStack {
            AreaPreview(gender: report.genderValue, area: report.area)
                .frame(width: 88, height: 96)
                .background(Color.primaryColor)
                .clipShape(.rect(cornerRadius: 10))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(report.area.rawValue)
                    .font(.weesal(AppFonts.title3))
                    .foregroundStyle(Color.primaryText)
                Text(report.date.arabicFormatted)
                    .font(.weesal(AppFonts.caption))
                    .foregroundStyle(Color.secondaryText)
                
                HStack(spacing: 6) {
                    LevelBadge(level: report.painLevel)
                    DaysBadge(days: report.days)
                }
                .padding(.top, 4)
            }
            
            Spacer()
            
            Image(systemName: "chevron.forward")
                .font(.title3)
                .foregroundStyle(Color.primaryText)
            
        }
        .padding(12)
        .background(.white, in: .rect(cornerRadius: 16))
        .shadow(color: .black.opacity(0.08), radius: 6, y: 2)
        .padding(.horizontal, 16)
    }
}

#Preview {

}
