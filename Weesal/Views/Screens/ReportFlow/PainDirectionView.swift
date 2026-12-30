import SwiftUI

// MARK: - مكان الألم (الخطوة ١) — كرتين في كل صف، والصف الفردي في النص
struct PainDirectionView: View {
    let directions: [PainDirection]
    @Binding var selected: PainDirection?
    
    private var rows: [[PainDirection]] {
        stride(from: 0, to: directions.count, by: 2).map {
            Array(directions[$0 ..< min($0 + 2, directions.count)])
        }
    }
    
    var body: some View {
        VStack(spacing: 32) {
            SignVideo(name: "painQuestion")
            
            VStack(spacing: 32) {
                ForEach(rows.indices, id: \.self) { index in
                    HStack(spacing: 32) {
                        ForEach(rows[index]) { direction in
                            card(direction)
                        }
                    }
                }
            }
        }
        .sensoryFeedback(.selection, trigger: selected)
    }
    
    private func card(_ direction: PainDirection) -> some View {
        SelectableCard(isSelected: selected == direction) {
            withAnimation(.easeInOut(duration: 0.2)) { selected = direction }
        } content: {
            ZStack(alignment: .top) {
                Image(direction.id)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 96, height: 108)
                    .frame(maxHeight: .infinity, alignment: .bottom)
                
                Text(direction.title)
                    .font(.weesal(AppFonts.subheadline))
                    .foregroundStyle(Color.primaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .padding(.horizontal, 6)
                    .padding(.top, 8)
            }
            .frame(width: 114, height: 134, alignment: .top)
        }
        .accessibilityLabel(direction.title)
    }
}

#Preview {
    @Previewable @State var selected: PainDirection?
    PainDirectionView(directions: BodyPart.chest.directions, selected: $selected)
        .padding()
        .environment(\.layoutDirection, .rightToLeft)
}
