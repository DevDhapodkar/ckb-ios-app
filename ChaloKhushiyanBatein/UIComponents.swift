import SwiftUI

struct BackgroundBlobsView: View {
    @State private var animate = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            // Blob 1
            Circle()
                .fill(LinearGradient(colors: [.orange, .red], startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 300, height: 300)
                .offset(x: animate ? -50 : 150, y: animate ? -200 : -100)
                .blur(radius: 50)
                .opacity(0.8)
            
            // Blob 2
            Circle()
                .fill(LinearGradient(colors: [.purple, .blue], startPoint: .topTrailing, endPoint: .bottomLeading))
                .frame(width: 400, height: 400)
                .offset(x: animate ? 150 : -100, y: animate ? 200 : 100)
                .blur(radius: 60)
                .opacity(0.7)
                
            // Blob 3
            Circle()
                .fill(LinearGradient(colors: [.yellow, .green], startPoint: .bottom, endPoint: .top))
                .frame(width: 250, height: 250)
                .offset(x: animate ? -100 : 50, y: animate ? 100 : 300)
                .blur(radius: 40)
                .opacity(0.6)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 10).repeatForever(autoreverses: true)) {
                animate.toggle()
            }
        }
    }
}

struct GlassmorphismModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(.ultraThinMaterial)
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 10)
    }
}

extension View {
    func glassmorphic() -> some View {
        self.modifier(GlassmorphismModifier())
    }
}

struct BouncyButtonModifier: ViewModifier {
    @State private var isPressed = false
    
    func body(content: Content) -> some View {
        content
            .scaleEffect(isPressed ? 0.9 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.5, blendDuration: 0), value: isPressed)
            .onLongPressGesture(minimumDuration: .infinity, maximumDistance: .infinity, pressing: { pressing in
                isPressed = pressing
            }, perform: {})
    }
}

extension View {
    func bouncy() -> some View {
        self.modifier(BouncyButtonModifier())
    }
}
