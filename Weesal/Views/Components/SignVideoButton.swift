import SwiftUI

// MARK: - زر لغة الإشارة (يفتح المقطع في شيت)
struct SignVideoButton: View {
    let videoName: String
    var showHint = false // true = تطلع اليد على الزر
    
    @State private var showVideo = false
    @AppStorage("hasSeenPainVideoHint") private var hasSeenHint = false
    
    var body: some View {
        Button {
            showVideo = true
            if showHint { hasSeenHint = true } // تختفي اليد بعد أول ضغطة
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
        // هالة خلف الزر (لازم تكون قبل الخلفية الرمادية)
        .background {
            if showHint && !hasSeenHint {
                Capsule()
                    .fill(Color.primaryColor)
                    .padding(-15) // كبر الهالة
                    .blur(radius: 6)
                
                    .allowsHitTesting(false)
                    .transition(.opacity)
            }
        }
        // خلفية رمادية خفيفة ورا الزر وقت ظهور اليد
        .background {
            if showHint && !hasSeenHint {
                Color.black.opacity(0.18)
                    .frame(width: 3000, height: 3000) // تغطي الشاشة كلها
                    .onTapGesture { hasSeenHint = true }  // ضغطة برا ترجعها عادية
                    .transition(.opacity)
                    .accessibilityHidden(true)
            }
        }
        .overlay(alignment: .bottomTrailing) {
            if showHint && !hasSeenHint {
                TapHand()
                    .offset(x: 15, y: 35)
            }
        }
        .animation(.easeInOut(duration: 0.5), value: hasSeenHint)
        .sheet(isPresented: $showVideo) {
            SignVideo(name: videoName)
                .padding(20)
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
                .presentationBackground(Color.primaryColor)
        }
    }
}
