import SwiftUI
import AVFoundation

// MARK: - مشغّل مقطع لغة الإشارة
// الاستخدام: SignVideo(name: "اسم المقطع بدون الصيغة")
struct SignVideo: View {
    let name: String
    
    @State private var player = AVPlayer()
    @State private var isPlaying = false
    @State private var progress = 0.0       // من 0 إلى 1
    
    // يدوّر على المقطع بأي صيغة من هذي
    private var url: URL? {
        for type in ["mp4", "mov", "m4v", "MP4", "MOV"] {
            if let url = Bundle.main.url(forResource: name, withExtension: type) {
                return url
            }
        }
        return nil
    }
    
    var body: some View {
        VStack(spacing: 12) {
            screen
            controls
        }
        .task(id: name) { await start() }
        .onDisappear { player.pause() }
    }
    
    // مكان العرض بمقاس المقطع 3:2
    private var screen: some View {
        ZStack {
            Color.secondaryColorLight
            if url == nil {
                Text("المقطع \(name) مو موجود")
                    .foregroundStyle(Color.secondaryText)
            } else {
                PlayerScreen(player: player)
                switch name{
                case "painDays":
                    VedioCaption(caption: "كم مدة الألم بالأيام؟")

                case "painLevel":
                    VedioCaption(caption: "كم شدة الألم؟")

                case "painQuestion":
                    VedioCaption(caption: "أين الألم؟")

                case "pregnant":
                    VedioCaption(caption: "هل أنتِ حامل؟")

                case "reports":
                    VedioCaption(caption: "التقارير")

                case "symptoms":
                    VedioCaption(caption: "أين تشعر بالألم؟")
                    
                default:
                    Text(" ")
                }


            }
        }
        .aspectRatio(3 / 2, contentMode: .fit)
        .fixedSize(horizontal: false, vertical: true)
        .clipShape(.rect(cornerRadius: 28))
        .shadow(color: Color.gray, radius: 4)

    }
    
    // إعادة، شريط التقدم، تشغيل وإيقاف
    private var controls: some View {
        HStack(spacing: 14) {
            controlButton("arrow.counterclockwise", label: "إعادة", action: replay)
            progressBar
            controlButton(isPlaying ? "pause.fill" : "play.fill",
                          label: isPlaying ? "إيقاف" : "تشغيل",
                          action: playOrPause)
        }
        .padding(.horizontal, 8)
    }
    
    private var progressBar: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.trackGray)
                    .frame(height: 4)
                Capsule()
                    .fill(Color.accentColor)
                    .frame(width: geo.size.width * progress, height: 4)
                Circle()
                    .fill(Color.accentColor)
                    .frame(width: 14, height: 14)
                    .offset(x: (geo.size.width - 14) * progress)
            }
            .frame(maxHeight: .infinity)
        }
        .frame(height: 40)
        .environment(\.layoutDirection, .leftToRight)
        .accessibilityHidden(true)
    }
    
    private func controlButton(_ icon: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .foregroundStyle(Color.primaryText)
                .frame(width: 44, height: 44)
                .background(.white, in: .circle)
                .shadow(color: .black.opacity(0.1), radius: 5, y: 3)
        }
        .accessibilityLabel(label)
    }
    
    // يحمّل المقطع ويشغّله، ويحدّث الشريط طول ما الشاشة مفتوحة
    private func start() async {
        guard let url else { return }
        player.replaceCurrentItem(with: AVPlayerItem(url: url))
        player.play()
        
        while !Task.isCancelled {
            isPlaying = player.timeControlStatus != .paused
            let total = player.currentItem?.duration.seconds ?? 0
            progress = total > 0 ? min(player.currentTime().seconds / total, 1) : 0
            try? await Task.sleep(for: .milliseconds(100))
        }
    }
    
    private func playOrPause() {
        if isPlaying {
            player.pause()
        } else if progress > 0.98 {
            replay()        // لو خلص المقطع يبدأ من جديد
        } else {
            player.play()
        }
    }
    
    private func replay() {
        player.seek(to: .zero)
        player.play()
    }
    
    private func VedioCaption(caption: String) -> some View {
        Text(caption)
            .font(.weesal(AppFonts.subheadline))
            .frame(maxWidth: .infinity)
            .padding(4)
            .background(Color.white.opacity(0.9))
            .foregroundStyle(Color.primaryText)
            .padding(.top, 230)
    }
}

// MARK: - يعرض الفيديو بدون أزرار Apple
struct PlayerScreen: UIViewRepresentable {
    let player: AVPlayer
    
    func makeUIView(context: Context) -> PlayerUIView {
        let view = PlayerUIView()
        view.playerLayer.player = player
        view.playerLayer.videoGravity = .resizeAspectFill     // يعبّي المربع كامل
        return view
    }
    
    func updateUIView(_ uiView: PlayerUIView, context: Context) {}
}

final class PlayerUIView: UIView {
    override class var layerClass: AnyClass { AVPlayerLayer.self }
    var playerLayer: AVPlayerLayer { layer as! AVPlayerLayer }
}

#Preview {
    SignVideo(name: "painDays")
        .padding()
}
