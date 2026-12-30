import SwiftUI

// MARK: - زر لغة الإشارة (يفتح المقطع في شيت)
struct SignVideoButton: View {
    let videoName: String
    
    @State private var showVideo = false
    
    var body: some View {
        Button {
            showVideo = true
        } label: {
            HStack(spacing: 6) {
                Image(systemName: "hand.raised")
                Image(systemName: "play.fill").font(.caption)
            }
            .foregroundStyle(Color.primaryColor)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(Color.accentColor, in: RoundedRectangle(cornerRadius: 14))
            .shadow(color: .black.opacity(0.08), radius: 6)
            .environment(\.layoutDirection, .leftToRight)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("فيديو لغة الإشارة")
        .sheet(isPresented: $showVideo) {
            SignVideo(name: videoName)
                .padding(20)
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
                .presentationBackground(Color.primaryColor)
        }
    }
}
