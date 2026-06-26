//
//  SplashScreenView.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI

struct SplashScreenView: View {
    @Binding var isFinished: Bool
    @Namespace private var animation
    
    // Animation states
    @State private var phase = 0 // 0: Cascading Tiles, 1: Morphing to Icon, 2: Wordmark Reveal
    @State private var tileScale: [CGFloat] = Array(repeating: 0.0, count: 9)
    @State private var tileRotation: [Double] = Array(repeating: -45.0, count: 9)
    @State private var wordmarkOpacity: Double = 0.0
    @State private var wordmarkBlur: CGFloat = 12
    
    let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 3)
    
    var body: some View {
        ZStack {
            // Frosted background
            Color.jillsNavy.ignoresSafeArea()
            
            // Subtle ambient light in the background
            RadialGradient(
                colors: [Color.jillsTeal.opacity(0.4), Color.clear],
                center: .center,
                startRadius: 0,
                endRadius: 400
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                if phase == 0 {
                    // Azulejos Cascading Grid
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(0..<9) { index in
                            AzulejoTileView(index: index)
                                .matchedGeometryEffect(id: "tile-\(index)", in: animation)
                                .scaleEffect(tileScale[index])
                                .rotationEffect(.degrees(tileRotation[index]))
                                .frame(height: 90)
                        }
                    }
                    .frame(width: 300, height: 300)
                    .transition(.opacity)
                } else {
                    // Compiled morphed app icon
                    AppIconView(size: 150, showBackground: true)
                        .matchedGeometryEffect(id: "tile-4", in: animation) // Center tile matches icon
                        .transition(.scale)
                }
                
                // Jill's Place Cascais Wordmark
                VStack(spacing: 6) {
                    Text("JILL'S PLACE")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .kerning(4)
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.jillsCream, Color.jillsCream.opacity(0.8)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                    
                    Text("C A S C A I S")
                        .font(.system(size: 14, weight: .medium))
                        .kerning(8)
                        .foregroundColor(Color.jillsLightTeal)
                }
                .opacity(wordmarkOpacity)
                .blur(radius: wordmarkBlur)
                .padding(.top, 10)
            }
            .padding()
            
            // Soft overlay border just to ground the view
            VisualEffectBlur(material: .systemThinMaterial)
                .opacity(phase == 2 ? 0.05 : 0.0)
                .ignoresSafeArea()
        }
        .onAppear {
            runCascadeSequence()
        }
    }
    
    private func runCascadeSequence() {
        // Step 1: Cascade tiles sequentially
        for i in 0..<9 {
            let delay = Double(i) * 0.12
            withAnimation(.spring(response: 0.6, dampingFraction: 0.65).delay(delay)) {
                tileScale[i] = 1.0
                tileRotation[i] = 0.0
            }
        }
        
        // Step 2: Morph to central app icon
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.75)) {
                phase = 1
            }
            
            // Step 3: Soft wordmark reveal
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                phase = 2
                withAnimation(.easeOut(duration: 1.0)) {
                    wordmarkOpacity = 1.0
                    wordmarkBlur = 0.0
                }
                
                // Let the splash finish and pass control to dashboard
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
                    withAnimation(.easeInOut(duration: 0.6)) {
                        isFinished = true
                    }
                }
            }
        }
    }
}

// Traditional Portuguese Azulejo tile drawn with SwiftUI vectors
struct AzulejoTileView: View {
    var index: Int
    
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let pad = w * 0.1
            
            ZStack {
                // Base
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.jillsCream)
                    .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
                
                // Blue details
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.jillsTeal.opacity(0.3), lineWidth: 1)
                    .padding(3)
                
                // Outer corners
                Path { p in
                    p.move(to: CGPoint(x: pad, y: pad))
                    p.addLine(to: CGPoint(x: pad * 2.5, y: pad))
                    p.addLine(to: CGPoint(x: pad, y: pad * 2.5))
                    p.closeSubpath()
                    
                    p.move(to: CGPoint(x: w - pad, y: pad))
                    p.addLine(to: CGPoint(x: w - pad * 2.5, y: pad))
                    p.addLine(to: CGPoint(x: w - pad, y: pad * 2.5))
                    p.closeSubpath()
                    
                    p.move(to: CGPoint(x: pad, y: h - pad))
                    p.addLine(to: CGPoint(x: pad * 2.5, y: h - pad))
                    p.addLine(to: CGPoint(x: pad, y: h - pad * 2.5))
                    p.closeSubpath()
                    
                    p.move(to: CGPoint(x: w - pad, y: h - pad))
                    p.addLine(to: CGPoint(x: w - pad * 2.5, y: h - pad))
                    p.addLine(to: CGPoint(x: w - pad, y: h - pad * 2.5))
                    p.closeSubpath()
                }
                .fill(Color.jillsTeal)
                
                // Central mandala / star
                Group {
                    // Core diamond
                    Rectangle()
                        .fill(Color.jillsLightTeal)
                        .frame(width: w * 0.35, height: h * 0.35)
                        .rotationEffect(.degrees(45))
                    
                    // Cross lines
                    Circle()
                        .stroke(Color.jillsCream, lineWidth: 2)
                        .frame(width: w * 0.2, height: h * 0.2)
                    
                    // Center dot
                    Circle()
                        .fill(Color.jillsTeal)
                        .frame(width: w * 0.12, height: h * 0.12)
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    SplashScreenView(isFinished: .constant(false))
}
