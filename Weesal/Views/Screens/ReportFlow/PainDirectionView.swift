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
        VStack(spacing: 24) {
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
            .padding(.top, 8)
            
            Spacer()
        }
        .sensoryFeedback(.selection, trigger: selected)
    }
    
    private func card(_ direction: PainDirection) -> some View {
        SelectableCard(isSelected: selected == direction) {
            withAnimation(.easeInOut(duration: 0.2)) { selected = direction }
        } content: {
            Image(direction.id)
                .resizable()
                .scaledToFit()
                .frame(width: 114, height: 134)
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
