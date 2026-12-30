import SwiftUI

struct SplashScreen: View {
    var onFinish: () -> Void = {}        // ينادى لما يخلص السبلاش
    
    @State private var letter = 1        // الحرف المعروض لحاله
    @State private var showWord = false  // مرحلة تجميع الكلمة
    @State private var count = 0         // كم حرف ظهر في الكلمة
    @State private var showLogo = false
    @State private var logoUp = false
    @State private var drift = false     // حركة الخلفية
    
    var body: some View {
        ZStack {
            Color.primaryColor.ignoresSafeArea()      // الخلفية بيج ثابتة
            
            if showLogo {
                logoView.transition(.opacity)
            } else {
                movingCircles
                if showWord {
                    wordView.transition(.opacity)
                } else {
                    // حرف واحد كبير في النص
                    hand(letter)
                        .frame(height: 170)
                        .id(letter)
                        .transition(.opacity.combined(with: .scale(scale: 0.9)))
                }
            }
        }
        .environment(\.layoutDirection, .leftToRight)
        .task { await play() }
    }
    
    // ترتيب الحركة
    func play() async {
        withAnimation(.easeInOut(duration: 4).repeatForever(autoreverses: true)) {
            drift = true
        }
        for number in 2...4 {                       // الحروف واحد واحد
            await wait(0.55)
            withAnimation(.easeInOut(duration: 0.3)) { letter = number }
        }
        await wait(0.6)
        withAnimation(.easeInOut(duration: 0.4)) { showWord = true }
        for number in 1...4 {                       // تتجمع من اليمين لليسار
            await wait(0.4)
            withAnimation(.easeOut(duration: 0.5)) { count = number }
        }
        await wait(1)
        withAnimation(.easeInOut(duration: 0.8)) { showLogo = true }
        await wait(2.4)
        onFinish()
    }
    
    func wait(_ seconds: Double) async {
        try? await Task.sleep(for: .seconds(seconds))
    }
    
    func hand(_ number: Int) -> some View {
        Image("splashHand\(number)")
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
        // الأيدي هي الملونة: أصفر وتركوازي بالتبادل
            .foregroundStyle(number % 2 == 1 ? Color.accentColor : Color.secondaryColor)
    }
    
    // الكلمة كاملة
    var wordView: some View {
        HStack(spacing: 8) {
            ForEach([4, 3, 2, 1], id: \.self) { number in
                hand(number)
                    .opacity(count >= number ? 1 : 0)
                    .offset(x: count >= number ? 0 : -20)
            }
        }
        .frame(height: 90)
        .padding(.horizontal, 24)
    }
    
    // دوائر ناعمة تتحرك بهدوء في الخلف
    var movingCircles: some View {
        ZStack {
            Blob(color: Color.accentColor.opacity(0.25), size: 320,
                 x: drift ? 90 : 170, y: drift ? -250 : -340)
            Blob(color: Color.secondaryColor.opacity(0.25), size: 280,
                 x: drift ? -90 : -170, y: drift ? 260 : 350)
        }
    }
    
    // اللوجو والاسم
    var logoView: some View {
        ZStack {
            Blob(color: Color.secondaryColor.opacity(0.3), size: 300, x: 200, y: -240)
            Blob(color: Color.secondaryColor.opacity(0.7), size: 250, x: -210, y: 330)
            
            VStack(spacing: 40) {
                Image("weesalLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 170)
                    .opacity(logoUp ? 1 : 0)
                    .offset(y: logoUp ? 0 : 50)
                    .animation(.easeOut(duration: 1.2), value: logoUp)
                
                VStack(spacing: 8) {
                    Text("وِصــــال")
                        .font(.weesal(48))
                        .foregroundStyle(Color.primaryText)
                    
                    Image("signSmall")
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 130)
                        .foregroundStyle(Color.secondaryColor)
                }
                .opacity(logoUp ? 1 : 0)
                .offset(y: logoUp ? 0 : 50)
                .animation(.easeOut(duration: 1.2).delay(0.25), value: logoUp)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
        .onAppear { logoUp = true }
    }
}

#Preview {
    SplashScreen()
}

