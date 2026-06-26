//
//  SecurityGateView.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI

struct SecurityGateView: View {
    @Binding var isPresented: Bool
    
    // Core shared check-in state
    @AppStorage("isCheckedIn") private var isCheckedIn = true
    
    // Animation phases
    @State private var phase = 0 // 0: Ready/Scanning NFC, 1: FaceID Scan, 2: Success Stamp
    @State private var nfcPulse = false
    @State private var faceIdProgress: Double = 0.0
    @State private var stampScale: CGFloat = 0.5
    @State private var stampOpacity: Double = 0.0
    @State private var rippleScale: CGFloat = 0.8
    @State private var rippleOpacity: Double = 0.0
    
    var body: some View {
        ZStack {
            // Dark Overlay Backing
            Color.jillsNavy.opacity(0.7)
                .ignoresSafeArea()
                .onTapGesture {
                    if phase != 1 {
                        withAnimation(.spring()) {
                            isPresented = false
                        }
                    }
                }
            
            // Central Security Gate Card
            VStack(spacing: 24) {
                // Header
                HStack {
                    Image(systemName: "lock.shield.fill")
                        .foregroundColor(.jillsElectricBlue)
                        .font(.system(size: 20))
                    Text("Campus Security Gate")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(.jillsNavy)
                    Spacer()
                    
                    if phase != 1 {
                        Button(action: {
                            withAnimation(.spring()) {
                                isPresented = false
                            }
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.jillsNavy.opacity(0.4))
                        }
                        .buttonStyle(TactileButtonStyle())
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)
                
                // Child Photo & Identity Frame
                VStack(spacing: 8) {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .foregroundColor(.jillsCream)
                        .background(Circle().fill(Color.jillsTeal))
                        .overlay(Circle().stroke(Color.jillsElectricBlue, lineWidth: 3))
                        .shadow(color: Color.jillsElectricBlue.opacity(0.2), radius: 6)
                    
                    Text("Mateo Silva")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundColor(.jillsNavy)
                    Text("Classroom: Ocean Room")
                        .font(.system(size: 12))
                        .foregroundColor(.jillsTeal.opacity(0.7))
                }
                
                Divider().background(Color.jillsNavy.opacity(0.1)).padding(.horizontal, 24)
                
                // Central Interactive State Area
                ZStack {
                    if phase == 0 {
                        // PHASE 0: NFC Scanner Wave Loop
                        VStack(spacing: 16) {
                            ZStack {
                                Circle()
                                    .stroke(Color.jillsElectricBlue.opacity(0.15), lineWidth: 4)
                                    .frame(width: 140, height: 140)
                                    .scaleEffect(nfcPulse ? 1.3 : 0.8)
                                    .opacity(nfcPulse ? 0.0 : 1.0)
                                
                                Circle()
                                    .stroke(Color.jillsElectricBlue.opacity(0.3), lineWidth: 6)
                                    .frame(width: 100, height: 100)
                                    .scaleEffect(nfcPulse ? 1.2 : 0.9)
                                    .opacity(nfcPulse ? 0.0 : 1.0)
                                
                                Circle()
                                    .fill(Color.jillsElectricBlue.opacity(0.1))
                                    .frame(width: 70, height: 70)
                                
                                Image(systemName: "sensor.tag.radiowaves.forward.fill")
                                    .font(.system(size: 26))
                                    .foregroundColor(.jillsElectricBlue)
                                    .neonGlow(color: .jillsElectricBlue, radius: 4)
                            }
                            
                            VStack(spacing: 4) {
                                Text("NFC Transmitter Active")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.jillsNavy)
                                Text("Hold top of iPhone near terminal")
                                    .font(.system(size: 11))
                                    .foregroundColor(.jillsTeal.opacity(0.6))
                            }
                            
                            Button(action: {
                                runFaceIdSimulation()
                            }) {
                                Text("Trigger Biometric Verification")
                                    .font(.system(size: 13, weight: .bold))
                                    .foregroundColor(.jillsCream)
                                    .padding(.horizontal, 16)
                                    .frame(height: 40)
                                    .background(Color.jillsNavy)
                                    .cornerRadius(12)
                            }
                            .buttonStyle(TactileButtonStyle())
                            .padding(.top, 10)
                        }
                        .transition(.opacity)
                        .onAppear {
                            withAnimation(.easeOut(duration: 1.8).repeatForever(autoreverses: false)) {
                                nfcPulse = true
                            }
                        }
                    } else if phase == 1 {
                        // PHASE 1: FaceID Scan simulation
                        VStack(spacing: 20) {
                            ZStack {
                                Image(systemName: "faceid")
                                    .font(.system(size: 64))
                                    .foregroundColor(.jillsElectricBlue)
                                    .neonGlow(color: .jillsElectricBlue, radius: 6)
                                
                                // Glowing laser scanning line
                                Rectangle()
                                    .fill(Color.jillsElectricBlue)
                                    .frame(width: 72, height: 3)
                                    .offset(y: faceIdProgress)
                                    .neonGlow(color: .jillsElectricBlue, radius: 4)
                            }
                            .frame(height: 100)
                            
                            Text("Verifying Identity...")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundColor(.jillsNavy)
                        }
                        .transition(.opacity)
                    } else {
                        // PHASE 2: Success Stamp and ripples
                        VStack(spacing: 16) {
                            ZStack {
                                // Expanding ripple rings
                                Circle()
                                    .stroke(isCheckedIn ? Color.jillsGreen : Color.jillsCoral, lineWidth: 3)
                                    .frame(width: 160, height: 160)
                                    .scaleEffect(rippleScale)
                                    .opacity(rippleOpacity)
                                
                                // Tactile stamp shape
                                ZStack {
                                    Circle()
                                        .stroke(isCheckedIn ? Color.jillsGreen : Color.jillsCoral, lineWidth: 4)
                                        .frame(width: 120, height: 120)
                                    
                                    VStack(spacing: 4) {
                                        Image(systemName: isCheckedIn ? "checkmark.circle.fill" : "arrow.down.right.and.arrow.up.left.cirlce")
                                            .font(.system(size: 24))
                                        Text(isCheckedIn ? "CHECKED IN" : "CHECKED OUT")
                                            .font(.system(size: 13, weight: .black, design: .rounded))
                                            .kerning(1)
                                    }
                                    .foregroundColor(isCheckedIn ? .jillsGreen : .jillsCoral)
                                    .rotationEffect(.degrees(-15))
                                }
                                .scaleEffect(stampScale)
                                .opacity(stampOpacity)
                            }
                            .frame(height: 160)
                            
                            VStack(spacing: 4) {
                                Text(isCheckedIn ? "Access Granted" : "Checkout Confirmed")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.jillsNavy)
                                Text(isCheckedIn ? "Welcome to Jill's Place!" : "Have a wonderful evening!")
                                    .font(.system(size: 12))
                                    .foregroundColor(.jillsTeal.opacity(0.6))
                            }
                            
                            Button(action: {
                                withAnimation(.spring()) {
                                    isPresented = false
                                }
                            }) {
                                Text("Dismiss Gate Pass")
                                    .font(.system(size: 13, weight: .bold))
                                    .foregroundColor(.jillsNavy)
                                    .padding(.horizontal, 20)
                                    .frame(height: 38)
                                    .glassPane(cornerRadius: 10, opacity: 0.15)
                            }
                            .buttonStyle(TactileButtonStyle())
                            .padding(.top, 10)
                        }
                        .transition(.scale)
                    }
                }
                .frame(height: 250)
                
                Spacer().frame(height: 20)
            }
            .frame(maxWidth: 320)
            .background(Color.jillsCream)
            .cornerRadius(32)
            .overlay(
                RoundedRectangle(cornerRadius: 32)
                    .stroke(Color.white.opacity(0.4), lineWidth: 1.5)
            )
            .shadow(color: Color.black.opacity(0.3), radius: 25, y: 10)
        }
    }
    
    // Face ID scanner animation triggers
    private func runFaceIdSimulation() {
        withAnimation(.spring()) {
            phase = 1
        }
        
        // Loop the scanning bar up and down
        withAnimation(.linear(duration: 0.7).repeatForever(autoreverses: true)) {
            faceIdProgress = 35.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            // End loop and trigger stamp phase
            faceIdProgress = 0.0
            
            // Toggle check state
            isCheckedIn.toggle()
            
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                phase = 2
            }
            
            // Trigger tactile stamp sensory pulse
            withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                stampScale = 1.05
                stampOpacity = 1.0
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                // Secondary settle animation
                withAnimation(.easeOut(duration: 0.2)) {
                    stampScale = 1.0
                }
                
                // Ripple ring expansion
                withAnimation(.easeOut(duration: 0.8)) {
                    rippleScale = 1.3
                    rippleOpacity = 0.7
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    withAnimation(.easeOut(duration: 0.5)) {
                        rippleOpacity = 0.0
                    }
                }
            }
        }
    }
}

#Preview {
    SecurityGateView(isPresented: .constant(true))
}
