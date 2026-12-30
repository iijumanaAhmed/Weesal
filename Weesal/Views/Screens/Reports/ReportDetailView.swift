import SwiftUI
import SwiftData

// MARK: - تفاصيل التقرير
struct ReportDetailView: View {
    let report: Report
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 32) {
                    
                    VStack(spacing: 4) {
                        Text(report.bodyPart)
                            .font(.weesal(AppFonts.title1))
                            .foregroundStyle(Color.primaryText)

                        Text(report.date.arabicFormatted)
                            .font(.weesal(AppFonts.subheadline))
                            .foregroundStyle(Color.secondaryText)
                    }
                    .frame(maxWidth: .infinity)
                    .overlay (alignment: .trailing){
                        SignVideoButton(videoName: "reports")
                            .padding(.trailing, 16)

                    }
                    .overlay(alignment: .leading) {
                        CircleButton(icon: "chevron.backward",
                                     label: "رجوع",
                                     color: .secondaryColorLight,
                                     iconColor: .primaryText,)
                        { dismiss() }
                        .padding(.leading, 16)
                    }
                    
                    AreaPreview(gender: report.genderValue, area: report.area, zoom: 1.8)
                        .frame(width: 220, height: 256)
                        .background(.white)
                        .clipShape(.rect(cornerRadius: 24))
                        .overlay {
                            RoundedRectangle(cornerRadius: 24).strokeBorder(Color.borderGray)
                        }
                    
                    infoCards
                    
                    symptoms
                }
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .background(Color.primaryColor.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
    }
    
    // الشدة، المدة، مكان الألم، الحمل
    private var infoCards: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("تفاصيل الألم")
                .font(.weesal(AppFonts.title3))
                .foregroundStyle(Color.primaryText)
                .padding(.horizontal, 24)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    InfoCard(title: "الشدة") {
                        LevelBadge(level: report.painLevel)
                        HStack(spacing: 4) {
                            ForEach(1...5, id: \.self) { level in
                                Circle()
                                    .fill(Color.painLevels[level - 1].opacity(level == report.painLevel ? 1 : 0.3))
                                    .frame(width: (level == report.painLevel ? 10 : 8))
                            }
                        }
                    }
                    .shadow(color: .gray.opacity(0.1), radius: 2)

                    
                    
                    InfoCard(title: "المدة") {
                        DaysBadge(days: report.days)
                        Text(Format.days(report.days))
                            .font(.weesal(AppFonts.caption))
                        

                    }
                    .shadow(color: .gray.opacity(0.1), radius: 2)

                    
                    if let direction = report.direction {
                        InfoCard(title: "مكان الألم") {
                            Image(direction.id)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 44)
                            Text(direction.title)
                                .font(.weesal(AppFonts.caption))

                        }
                        .shadow(color: .gray.opacity(0.1), radius: 2)

                    }
                    
                    if let answer = report.pregnancyAnswer {
                        InfoCard(title: "حامل؟") {
                            Image(answer.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 44)
                            Text(answer.rawValue)
                                .font(.weesal(AppFonts.caption))

                        }
                        .shadow(color: .gray.opacity(0.1), radius: 2)

                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 4)
            }
            .environment(\.layoutDirection, .rightToLeft)

        }
    }
    
    private var symptoms: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("الأعراض")
                .font(.weesal(AppFonts.title3))
                .foregroundStyle(Color.primaryText)
                .padding(.horizontal, 24)
            
            if report.symptoms.isEmpty {
                Text("ما فيه أعراض")
                    .font(.weesal(AppFonts.subheadline))
                    .foregroundStyle(Color.secondaryText)
                    .padding(.horizontal, 24)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(report.symptoms) { symptom in
                            SymptomCard(symptom: symptom)
                                .allowsHitTesting(false)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 4)
                }
                .environment(\.layoutDirection, .rightToLeft)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - كرت معلومة صغير (عنوان فوق ومحتوى تحت)
private struct InfoCard<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content
    
    var body: some View {
        VStack(spacing: 8) {
            Text(title)
                .font(.weesal(AppFonts.subheadline))

            content
        }
        .font(.footnote)
        .frame(width: 114, height: 134)
        .background(.white, in: .rect(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16).strokeBorder(Color.borderGray)
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    let container = try! ModelContainer(for: Report.self,
                                        configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    let report = Report(gender: .female, bodyPart: .chest,
                        painDirection: BodyPart.chest.directions.last,
                        painLevel: 2, symptomIDs: [],
                        days: 2, pregnancy: .yes)
    container.mainContext.insert(report)
    
    return NavigationStack {
        ReportDetailView(report: report)
    }
    .environment(\.layoutDirection, .rightToLeft)
    .modelContainer(container)
}
