import SwiftUI

// MARK: - Spring Animation
public extension Animation {
    static var smooth: Animation {
        .spring(response: 0.3, dampingFraction: 0.7)
    }
}

// MARK: - Animated Button
public struct AnimatedButton<Label: View>: View {
    let action: () -> Void
    let label: Label
    @State private var isPressed = false
    
    public init(action: @escaping () -> Void, @ViewBuilder label: () -> Label) {
        self.action = action
        self.label = label()
    }
    
    public var body: some View {
        Button(action: action) {
            label
                .scaleEffect(isPressed ? 0.95 : 1.0)
        }
        .buttonStyle(.plain)
        .onLongPressGesture(minimumDuration: .infinity, pressing: { pressing in
            withAnimation(.smooth) {
                isPressed = pressing
            }
        }, perform: {})
    }
}

// MARK: - Shimmer Effect
public struct ShimmerModifier: ViewModifier {
    @State private var phase: CGFloat = 0
    
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .overlay(
                LinearGradient(
                    colors: [.clear, .white.opacity(0.3), .clear],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .offset(x: phase)
                .mask(content)
            )
            .onAppear {
                withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                    phase = 300
                }
            }
    }
}

public extension View {
    func shimmer() -> some View {
        modifier(ShimmerModifier())
    }
}
