import SwiftUI

// MARK: - إطار الكرت القابل للاختيار (الأعراض، مكان الألم، الحمل)
// خلفية وإطار تركوازي وعلامة صح لما يكون مختار
struct SelectableCard<Content: View>: View {
    let isSelected: Bool
    let action: () -> Void
    @ViewBuilder let content: Content
    
    var body: some View {
        Button(action: action) {
            content
                .background(isSelected ? Color.selectedBackground : .white)
                .clipShape(.rect(cornerRadius: 16))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(isSelected ? Color.secondaryColor : Color.borderGray,
                                      lineWidth: isSelected ? 2 : 1)
                }
                .overlay(alignment: .bottomLeading) {
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.title3)
                            .foregroundStyle(.white, Color.secondaryColor)
                            .padding(5)
                            .transition(.scale.combined(with: .opacity))
                    }
                }
                .shadow(color: isSelected ? Color.secondaryColor.opacity(0.5) : .gray.opacity(0.1),
                        radius: isSelected ? 4 : 2)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
