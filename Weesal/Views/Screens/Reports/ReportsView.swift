import SwiftUI
import SwiftData

// MARK: - التقارير (القائمة أو "لا يوجد تقارير")
struct ReportsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Report.date, order: .reverse) private var reports: [Report]
    @State private var showDeleteAlert = false
    @State private var reportToDelete: Report?
    
    let selected: Gender
    private var filteredReports: [Report] {
        reports.filter { report in
            report.gender == selected.rawValue
        }
    }
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 205) {
                Text("التقارير")
                    .font(.weesal(AppFonts.largeTitle))
                    .foregroundStyle(Color.primaryText)
                SignVideoButton(videoName: "reports")
            }
            
            if filteredReports.isEmpty {
                VStack(spacing: 16) {
                    Circle()
                        .stroke(Color.secondaryColor, style: StrokeStyle(lineWidth: 4, dash: [12, 8]))
                        .frame(width: 104, height: 104)
                        .overlay {
                            Image(systemName: "list.clipboard")
                                .font(.system(size: 44))
                                .foregroundStyle(Color.secondaryColor)
                        }
                        .overlay(alignment: .bottomLeading) { // تحت يمين بالعربي
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: 36))
                                .foregroundStyle(.white, Color.alertRed)
                                .offset(x: 8, y: 8)
                        }
                    
                    Text("لا يوجد تقارير")
                        .font(.weesal(AppFonts.title2))
                        .foregroundStyle(Color.primaryText)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.bottom, 90)
                .accessibilityElement(children: .combine)
                
            } else {
                List {
                    ForEach(filteredReports) { report in
                        NavigationLink {
                            ReportDetailView(
                                report: report
                            )
                            .toolbar(.hidden, for: .navigationBar)
                            .toolbar(.hidden, for: .tabBar)
                        } label: {
                            ReportCard(
                                report: report
                            )
                        }
                        .buttonStyle(.plain)
                        .navigationLinkIndicatorVisibility(.hidden)
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                        .listRowInsets(EdgeInsets(
                            top: 6,
                            leading: 0,
                            bottom: 6,
                            trailing: 0
                        ))
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            Button(role: .destructive) {
                                reportToDelete = report
                                showDeleteAlert = true
                            } label: {
                                Label("حذف", systemImage: "trash")
                            }
                        }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                
            }
        }
        .padding(.top, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background {
            ZStack {
                Color.primaryColor
                Blob(color: Color.secondaryColor.opacity(0.8), size: 260, x: -150, y: -420)
                Blob(color: Color.accentColor.opacity(0.8), size: 180, x: 180, y: 380)
            }
            .environment(\.layoutDirection, .leftToRight)
            .ignoresSafeArea()
        }
        .alert("تأكيد الحذف", isPresented: $showDeleteAlert) {

            Button("حذف", role: .destructive) {
                if let report = reportToDelete {
                    modelContext.delete(report)
                    reportToDelete = nil
                }
            }

            Button("إلغاء", role: .cancel) {
                reportToDelete = nil
            }

        } message: {
            Text("هل أنت متأكد من حذف هذا التقرير؟")
        }
        
    }
    
    
}

#Preview {
    NavigationStack {
        ReportsView(selected: .female)
    }
    .environment(\.layoutDirection, .rightToLeft)
    .modelContainer(for: Report.self, inMemory: true)
}
