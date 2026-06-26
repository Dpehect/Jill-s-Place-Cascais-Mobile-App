//
//  AppIconView.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI

struct AppIconView: View {
    var size: CGFloat = 120
    var showBackground: Bool = true
    
    var body: some View {
        ZStack {
            if showBackground {
                // Premium app icon background: Navy base with a soft teal radial glow
                RoundedRectangle(cornerRadius: size * 0.223, style: .continuous)
                    .fill(
                        RadialGradient(
                            colors: [Color.jillsTeal.opacity(0.8), Color.jillsNavy],
                            center: .center,
                            startRadius: 0,
                            endRadius: size * 0.8
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: size * 0.223, style: .continuous)
                            .stroke(
                                LinearGradient(
                                    colors: [.white.opacity(0.2), .clear],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1.5
                            )
                    )
                    .shadow(color: Color.black.opacity(0.3), radius: size * 0.1, x: 0, y: size * 0.05)
            }
            
            // Vector elements: Lighthouse + Heart + Handprint
            GeometryReader { geo in
                let w = geo.size.width
                let h = geo.size.height
                let scale = min(w, h)
                
                ZStack {
                    // 1. Glowing light beams from the lighthouse
                    LightBeams(scale: scale)
                        .opacity(0.85)
                    
                    // 2. Lighthouse Tower Shape
                    LighthouseTower(scale: scale)
                        .fill(
                            LinearGradient(
                                colors: [Color.jillsLightTeal, Color.jillsTeal],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .shadow(color: Color.jillsElectricBlue.opacity(0.3), radius: scale * 0.03)
                    
                    // 3. Heart Shape on the tower body (the focus container)
                    HeartShape()
                        .fill(Color.jillsCream)
                        .frame(width: scale * 0.26, height: scale * 0.26)
                        .position(x: w * 0.5, y: h * 0.58)
                        .shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 2)
                    
                    // 4. Stylized Child's Handprint within the heart
                    ChildHandprint(scale: scale * 0.22)
                        .fill(Color.jillsElectricBlue)
                        .position(x: w * 0.5, y: h * 0.58)
                    
                    // 5. Lighthouse Lantern Room and Cap
                    LighthouseCap(scale: scale)
                        .fill(Color.jillsElectricBlue)
                }
            }
            .frame(width: size * 0.8, height: size * 0.8)
        }
        .frame(width: size, height: size)
    }
}

// Custom shapes for the Lighthouse components

struct LighthouseTower: Shape {
    let scale: CGFloat
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        
        // Base of tower (bottom coordinates)
        let bottomLeft = CGPoint(x: w * 0.36, y: h * 0.85)
        let bottomRight = CGPoint(x: w * 0.64, y: h * 0.85)
        
        // Top of tower (just below the gallery/lantern)
        let topLeft = CGPoint(x: w * 0.43, y: h * 0.38)
        let topRight = CGPoint(x: w * 0.57, y: h * 0.38)
        
        path.move(to: bottomLeft)
        path.addLine(to: topLeft)
        path.addLine(to: topRight)
        path.addLine(to: bottomRight)
        path.closeSubpath()
        
        // Base foundation blocks
        path.addRoundedRect(
            in: CGRect(x: w * 0.32, y: h * 0.85, width: w * 0.36, height: h * 0.05),
            cornerSize: CGSize(width: 2, height: 2)
        )
        
        return path
    }
}

struct LighthouseCap: Shape {
    let scale: CGFloat
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        
        // Gallery platform
        path.addRect(CGRect(x: w * 0.40, y: h * 0.36, width: w * 0.20, height: h * 0.025))
        
        // Lantern room glass chamber
        path.addRect(CGRect(x: w * 0.43, y: h * 0.28, width: w * 0.14, height: h * 0.08))
        
        // Roof dome
        path.move(to: CGPoint(x: w * 0.42, y: h * 0.28))
        path.addQuadCurve(
            to: CGPoint(x: w * 0.58, y: h * 0.28),
            control: CGPoint(x: w * 0.5, y: h * 0.18)
        )
        path.closeSubpath()
        
        // Light bulb center
        path.addEllipse(in: CGRect(x: w * 0.47, y: h * 0.30, width: w * 0.06, height: h * 0.04))
        
        return path
    }
}

struct LightBeams: View {
    let scale: CGFloat
    @State private var pulse = false
    
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height
            let centerLight = CGPoint(x: w * 0.5, y: h * 0.32)
            
            // Left light cone path
            var leftCone = Path()
            leftCone.move(to: centerLight)
            leftCone.addLine(to: CGPoint(x: 0, y: h * 0.15))
            leftCone.addLine(to: CGPoint(x: 0, y: h * 0.45))
            leftCone.closeSubpath()
            
            // Right light cone path
            var rightCone = Path()
            rightCone.move(to: centerLight)
            rightCone.addLine(to: CGPoint(x: w, y: h * 0.15))
            rightCone.addLine(to: CGPoint(x: w, y: h * 0.45))
            rightCone.closeSubpath()
            
            // Fill with gradient to simulate bright light dispersion
            let colors = Gradient(colors: [Color.jillsElectricBlue.opacity(0.85), Color.jillsElectricBlue.opacity(0.0)])
            
            context.fill(
                leftCone,
                with: .radialGradient(
                    colors,
                    center: centerLight,
                    startRadius: 0,
                    endRadius: w * 0.5
                )
            )
            context.fill(
                rightCone,
                with: .radialGradient(
                    colors,
                    center: centerLight,
                    startRadius: 0,
                    endRadius: w * 0.5
                )
            )
        }
        .scaleEffect(pulse ? 1.05 : 0.98)
        .blur(radius: 2)
        .onAppear {
            withAnimation(.easeInOut(duration: 2.2).repeatForever(autoreverses: true)) {
                pulse.toggle()
            }
        }
    }
}

struct HeartShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let height = rect.height
        
        path.move(to: CGPoint(x: width/2, y: height * 0.25))
        path.addCurve(
            to: CGPoint(x: width * 0.1, y: height * 0.45),
            control1: CGPoint(x: width * 0.35, y: 0),
            control2: CGPoint(x: width * 0.1, y: height * 0.2)
        )
        path.addCurve(
            to: CGPoint(x: width/2, y: height * 0.92),
            control1: CGPoint(x: width * 0.1, y: height * 0.7),
            control2: CGPoint(x: width * 0.38, y: height * 0.85)
        )
        path.addCurve(
            to: CGPoint(x: width * 0.9, y: height * 0.45),
            control1: CGPoint(x: width * 0.62, y: height * 0.85),
            control2: CGPoint(x: width * 0.9, y: height * 0.7)
        )
        path.addCurve(
            to: CGPoint(x: width/2, y: height * 0.25),
            control1: CGPoint(x: width * 0.9, y: height * 0.2),
            control2: CGPoint(x: width * 0.65, y: 0)
        )
        path.closeSubpath()
        return path
    }
}

struct ChildHandprint: Shape {
    let scale: CGFloat
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        
        // Base palm oval
        path.addEllipse(in: CGRect(x: w * 0.32, y: h * 0.45, width: w * 0.36, height: h * 0.32))
        
        // Pinky finger
        path.addEllipse(in: CGRect(x: w * 0.20, y: h * 0.32, width: w * 0.08, height: h * 0.24))
        // Ring finger
        path.addEllipse(in: CGRect(x: w * 0.34, y: h * 0.20, width: w * 0.09, height: h * 0.30))
        // Middle finger
        path.addEllipse(in: CGRect(x: w * 0.46, y: h * 0.16, width: w * 0.09, height: h * 0.32))
        // Index finger
        path.addEllipse(in: CGRect(x: w * 0.58, y: h * 0.21, width: w * 0.09, height: h * 0.29))
        // Thumb (tilted)
        path.addEllipse(in: CGRect(x: w * 0.68, y: h * 0.42, width: w * 0.13, height: h * 0.14))
        
        return path
    }
}

#Preview {
    ZStack {
        Color.jillsNavy.ignoresSafeArea()
        AppIconView(size: 200)
    }
}
