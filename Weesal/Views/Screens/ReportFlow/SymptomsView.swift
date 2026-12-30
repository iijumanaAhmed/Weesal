import SwiftUI

// MARK: - الأعراض (الخطوة ٣) — ٦ كروت في كل صفحة، وتقدرين تختارين أكثر من عرض
struct SymptomsView: View {
    let symptoms: [Symptom]
    @Binding var selectedIDs: Set<String>
    
    @State private var page: Int? = 0
    
    private let columns = Array(repeating: GridItem(.fixed(114), spacing: 8), count: 3)
    
    private var pages: [[Symptom]] {
        stride(from: 0, to: symptoms.count, by: 6).map {
            Array(symptoms[$0 ..< min($0 + 6, symptoms.count)])
        }
    }
    
    var body: some View {
        VStack(spacing: 8) {
            SignVideo(name: "symptoms")
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 0) {
                    ForEach(pages.indices, id: \.self) { index in
                        LazyVGrid(columns: columns, spacing: 8) {
                            ForEach(pages[index]) { symptom in
                                SymptomCard(symptom: symptom,
                                            isSelected: selectedIDs.contains(symptom.id)) {
                                    toggle(symptom)
                                }
                            }
                        }
                        .padding(.vertical, 4) // مساحة للظل
                        .frame(maxHeight: .infinity, alignment: .top)
                        .containerRelativeFrame(.horizontal)
                        .id(index)
                    }
                }
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.paging)
            .scrollPosition(id: $page)
            .scrollDisabled(pages.count < 2)
            .frame(height: 284)
            
            if pages.count > 1 {
                pageDots
            }
            
            Spacer()
        }
        .sensoryFeedback(.selection, trigger: selectedIDs)
    }
    
    // ضغطة تختار، وضغطة ثانية تلغي
    private func toggle(_ symptom: Symptom) {
        withAnimation(.easeInOut(duration: 0.2)) {
            if selectedIDs.contains(symptom.id) {
                selectedIDs.remove(symptom.id)
            } else {
                selectedIDs.insert(symptom.id)
            }
        }
    }
    
    // نقاط الصفحات (الأولى على اليمين)
    private var pageDots: some View {
        HStack(spacing: 4) {
            ForEach(pages.indices, id: \.self) { index in
                Capsule()
                    .fill(page == index ? Color.secondaryColor : Color.trackGray)
                    .frame(width: page == index ? 18 : 6, height: 6)
            }
        }
        .animation(.easeInOut, value: page)
        .accessibilityHidden(true)
    }
}

#Preview {
    @Previewable @State var selected: Set<String> = ["nausea"]
    SymptomsView(symptoms: BodyPart.head.symptoms, selectedIDs: $selected)
        .padding()
        .environment(\.layoutDirection, .rightToLeft)
}
