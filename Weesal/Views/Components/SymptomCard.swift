import SwiftUI

// MARK: - كرت العرض (اسم فوق وكاركتر تحت)
struct SymptomCard: View {
    let symptom: Symptom
    var isSelected = false
    var action: () -> Void = {}
    
    var body: some View {
        SelectableCard(isSelected: isSelected, action: action) {
            ZStack(alignment: .top) {
                // صورة الكاركتر بمقاس الكرت ومكانه نفس سكتش
                Image(symptom.id)
                    .resizable()
                    .scaledToFit()
                
                Text(symptom.title)
                    .font(.weesal(AppFonts.subheadline))
                    .foregroundStyle(Color.primaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .padding(.horizontal, 6)
                    .padding(.top, 8)
            }
            .frame(width: 114, height: 134, alignment: .top)
        }
        .accessibilityLabel(symptom.title)
    }
}

#Preview {
    SymptomCard(symptom: .headache, isSelected: true)
        .environment(\.layoutDirection, .rightToLeft)
}
