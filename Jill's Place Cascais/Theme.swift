//
//  Theme.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI

extension Color {
    static let jillsNavy = Color(red: 10/255, green: 17/255, blue: 40/255)         // #0A1128 - Deep Navy
    static let jillsCream = Color(red: 251/255, green: 248/255, blue: 243/255)     // #FBF8F3 - Warm Cream
    static let jillsDarkCream = Color(red: 244/255, green: 238/255, blue: 224/255) // Darker cream for depth
    static let jillsTeal = Color(red: 27/255, green: 73/255, blue: 101/255)        // #1B4965 - Coastal Deep Teal
    static let jillsLightTeal = Color(red: 98/255, green: 182/255, blue: 203/255)  // #62B6CB - Soft Seaside Teal
    static let jillsElectricBlue = Color(red: 0/255, green: 180/255, blue: 216/255) // #00B4D8 - Vivid Accent Blue
    static let jillsCoral = Color(red: 230/255, green: 95/255, blue: 92/255)       // Subtle coral warning/accent
    static let jillsGreen = Color(red: 42/255, green: 157/255, blue: 143/255)      // Positive Green
}

// Glassmorphism modifier
struct GlassPaneModifier: ViewModifier {
    var cornerRadius: CGFloat
    var opacity: Double = 0.12
    var borderOpacity: Double = 0.15
    var shadowRadius: CGFloat = 8
    
    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.white.opacity(opacity))
                    .background(
                        VisualEffectBlur(material: .systemUltraThinMaterial)
                            .cornerRadius(cornerRadius)
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(borderOpacity * 2),
                                Color.white.opacity(borderOpacity)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            )
            .shadow(color: Color.black.opacity(0.08), radius: shadowRadius, x: 0, y: 4)
    }
}

// Visual Effect Blur helper using UIKit's UIVisualEffectView
struct VisualEffectBlur: UIViewRepresentable {
    var material: UIBlurEffect.Style
    
    func makeUIView(context: Context) -> UIVisualEffectView {
        let view = UIVisualEffectView(effect: UIBlurEffect(style: material))
        return view
    }
    
    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
        uiView.effect = UIBlurEffect(style: material)
    }
}

extension View {
    func glassPane(cornerRadius: CGFloat = 16, opacity: Double = 0.12, borderOpacity: Double = 0.15) -> some View {
        self.modifier(GlassPaneModifier(cornerRadius: cornerRadius, opacity: opacity, borderOpacity: borderOpacity))
    }
    
    func neonGlow(color: Color = .jillsElectricBlue, radius: CGFloat = 8) -> some View {
        self.shadow(color: color.opacity(0.5), radius: radius, x: 0, y: 0)
            .shadow(color: color.opacity(0.3), radius: radius * 2, x: 0, y: 0)
    }
}

// Spring & tilt gesture button style for premium tactile feedback
struct TactileButtonStyle: ButtonStyle {
    var scale: CGFloat = 0.96
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scale : 1.0)
            .animation(.spring(response: 0.35, dampingFraction: 0.6, blendDuration: 0), value: configuration.isPressed)
    }
}

// Custom 3D Tilt Modifier for buttons
struct TactileTiltModifier: ViewModifier {
    @State private var tiltAngle: Double = 0.0
    @State private var tiltAxis: (x: CGFloat, y: CGFloat) = (0, 0)
    
    func body(content: Content) -> some View {
        content
            .rotation3DEffect(
                .degrees(tiltAngle),
                axis: (x: tiltAxis.x, y: tiltAxis.y, z: 0.0)
            )
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        let midX = value.location.x - 50 // assume average width, normalized
                        let midY = value.location.y - 30
                        
                        // Map displacement to tilt
                        tiltAxis = (-midY, midX) // rotation axis is perpendicular to drag direction
                        tiltAngle = min(max(sqrt(midX*midX + midY*midY) / 10.0, -10.0), 10.0)
                    }
                    .onEnded { _ in
                        withAnimation(.spring(response: 0.45, dampingFraction: 0.6)) {
                            tiltAngle = 0.0
                        }
                    }
            )
    }
}

extension View {
    func tactileTilt() -> some View {
        self.modifier(TactileTiltModifier())
    }
}
