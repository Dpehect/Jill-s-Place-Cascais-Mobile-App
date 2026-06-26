//
//  ChildDashboardView.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI
import Charts
import AVKit
import Combine

struct MilestoneProgress: Identifiable {
    let id = UUID()
    let week: String
    let value: Double
}

struct LanguageSkill: Identifiable {
    let id = UUID()
    let language: String
    let skillType: String
    let value: Int
}

struct CheckpointDetail: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let statusText: String
    let fullDetails: String
}

struct ChildDashboardView: View {
    // Checkpoint Detent Trigger states
    @State private var activeCheckpoint: CheckpointDetail? = nil
    
    // Live stream state
    @State private var isMuted = true
    @State private var liveTime = Date()
    let timer = Timer.publish(every: 1.0, on: .main, in: .common).autoconnect()
    
    // Video Player using native AVPlayer
    @State private var player: AVPlayer = {
        let p = AVPlayer(url: URL(string: "https://assets.mixkit.co/videos/preview/mixkit-kids-playing-with-colorful-blocks-41907-large.mp4") ?? URL(fileURLWithPath: ""))
        p.actionAtItemEnd = .none
        return p
    }()
    
    // Charts Mock Data
    let socialGrowth = [
        MilestoneProgress(week: "Wk 1", value: 30),
        MilestoneProgress(week: "Wk 2", value: 45),
        MilestoneProgress(week: "Wk 3", value: 55),
        MilestoneProgress(week: "Wk 4", value: 72),
        MilestoneProgress(week: "Wk 5", value: 88),
        MilestoneProgress(week: "Wk 6", value: 94)
    ]
    
    let languageSkills = [
        LanguageSkill(language: "English", skillType: "Speaking", value: 85),
        LanguageSkill(language: "English", skillType: "Listening", value: 92),
        LanguageSkill(language: "Portuguese", skillType: "Speaking", value: 70),
        LanguageSkill(language: "Portuguese", skillType: "Listening", value: 78)
    ]
    
    var body: some View {
        ZStack {
            // Background
            Color.jillsCream.ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 24) {
                    
                    // 1. Live stream video feed placeholder
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Circle()
                                .fill(Color.jillsCoral)
                                .frame(width: 8, height: 8)
                                .neonGlow(color: .jillsCoral, radius: 4)
                            
                            Text("LIVE FEED • OCEAN ROOM")
                                .font(.system(size: 11, weight: .black))
                                .foregroundColor(.jillsNavy)
                            
                            Spacer()
                            
                            Text(timeFormatter.string(from: liveTime))
                                .font(.system(size: 11, weight: .semibold, design: .monospaced))
                                .foregroundColor(.jillsNavy.opacity(0.6))
                                .onReceive(timer) { input in
                                    liveTime = input
                                }
                        }
                        .padding(.horizontal, 20)
                        
                        ZStack(alignment: .bottomLeading) {
                            // Native SwiftUI VideoPlayer View
                            VideoPlayer(player: player)
                                .frame(height: 200)
                                .overlay(
                                    ZStack {
                                        // Scanline effect overlay
                                        VStack(spacing: 4) {
                                            ForEach(0..<40) { _ in
                                                Divider()
                                                    .background(Color.white.opacity(0.03))
                                            }
                                        }
                                        .allowsHitTesting(false)
                                        
                                        // Camera Overlay Frame Corners
                                        cameraFrameOverlay
                                            .allowsHitTesting(false)
                                    }
                                )
                            
                            // Audio Toggle Button
                            Button(action: {
                                isMuted.toggle()
                                player.isMuted = isMuted
                            }) {
                                Image(systemName: isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.jillsCream)
                                    .frame(width: 36, height: 36)
                                    .background(Color.black.opacity(0.5))
                                    .clipShape(Circle())
                                    .padding(12)
                            }
                            .buttonStyle(TactileButtonStyle())
                        }
                        .cornerRadius(24)
                        .padding(.horizontal, 20)
                        .shadow(color: Color.black.opacity(0.12), radius: 8, y: 4)
                        .onAppear {
                            player.isMuted = isMuted
                            player.play()
                            // Loop video observation
                            NotificationCenter.default.addObserver(
                                forName: .AVPlayerItemDidPlayToEndTime,
                                object: player.currentItem,
                                queue: .main
                            ) { _ in
                                player.seek(to: .zero)
                                player.play()
                            }
                        }
                    }
                    .padding(.top, 70) // Top offset for custom nav bar
                    
                    // 2. Real-time Control Checkpoints Grid
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Real-time Checkpoints")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsNavy)
                            .padding(.horizontal, 20)
                        
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                            checkpointCard(
                                detail: CheckpointDetail(
                                    title: "Activity",
                                    icon: "paintpalette.fill",
                                    statusText: "Art Class",
                                    fullDetails: "Mateo is currently painting a lighthouse card using local coastal shells and blue watercolor. He is expressing high focus and engagement."
                                ),
                                color: .jillsTeal
                            )
                            checkpointCard(
                                detail: CheckpointDetail(
                                    title: "Nap Time",
                                    icon: "bed.double.fill",
                                    statusText: "Asleep",
                                    fullDetails: "Mateo fell asleep smoothly at 01:15 PM. Breathing rate is regular. Scheduled wake-up is 02:30 PM."
                                ),
                                color: .jillsElectricBlue
                            )
                            checkpointCard(
                                detail: CheckpointDetail(
                                    title: "Meals Eaten",
                                    icon: "fork.knife",
                                    statusText: "100% Finished",
                                    fullDetails: "Mateo ate all of his fresh sea bass fillet and steamed broccoli today. He asked for second helpings of sliced strawberries."
                                ),
                                color: .jillsGreen
                            )
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    // 3. Developmental Progress Charts
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Developmental Metrics")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsNavy)
                        
                        // Chart 1: Social Skills Growth (Area/Line)
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Image(systemName: "figure.2.and.child.holdinghands")
                                    .foregroundColor(.jillsTeal)
                                Text("Social Integration & Play Skills")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.jillsNavy)
                            }
                            
                            Chart {
                                ForEach(socialGrowth) { item in
                                    AreaMark(
                                        x: .value("Week", item.week),
                                        y: .value("Score", item.value)
                                    )
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [Color.jillsTeal.opacity(0.4), Color.jillsTeal.opacity(0.0)],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .interpolationMethod(.catmullRom)
                                    
                                    LineMark(
                                        x: .value("Week", item.week),
                                        y: .value("Score", item.value)
                                    )
                                    .lineStyle(StrokeStyle(lineWidth: 3))
                                    .foregroundStyle(Color.jillsTeal)
                                    .interpolationMethod(.catmullRom)
                                    
                                    PointMark(
                                        x: .value("Week", item.week),
                                        y: .value("Score", item.value)
                                    )
                                    .foregroundStyle(Color.jillsElectricBlue)
                                }
                            }
                            .frame(height: 160)
                            .chartYScale(domain: 0...100)
                        }
                        .padding(.all, 16)
                        .glassPane(cornerRadius: 22)
                        
                        // Chart 2: Language Acquisition (Bar Chart)
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Image(systemName: "bubble.left.and.exclamationmark.bubble.right.fill")
                                    .foregroundColor(.jillsElectricBlue)
                                Text("Bilingual Adaptability (PT & EN)")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.jillsNavy)
                            }
                            
                            Chart {
                                ForEach(languageSkills) { item in
                                    BarMark(
                                        x: .value("Skill", item.skillType),
                                        y: .value("Proficiency", item.value),
                                        stacking: .standard
                                    )
                                    .foregroundStyle(by: .value("Language", item.language))
                                    .cornerRadius(6)
                                }
                            }
                            .frame(height: 160)
                            .chartForegroundStyleScale([
                                "English": Color.jillsTeal,
                                "Portuguese": Color.jillsElectricBlue
                            ])
                        }
                        .padding(.all, 16)
                        .glassPane(cornerRadius: 22)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 80) // bottom padding for menu bar overlap
                }
            }
        }
        // Expand Checkpoint Detent Modal
        .sheet(item: $activeCheckpoint) { detail in
            VStack(spacing: 24) {
                // Handle indicator
                Capsule()
                    .fill(Color.jillsNavy.opacity(0.12))
                    .frame(width: 40, height: 5)
                    .padding(.top, 12)
                
                HStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(Color.jillsElectricBlue.opacity(0.12))
                            .frame(width: 54, height: 54)
                        Image(systemName: detail.icon)
                            .font(.system(size: 24))
                            .foregroundColor(.jillsElectricBlue)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(detail.title)
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsNavy)
                        Text(detail.statusText)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.jillsGreen)
                    }
                    Spacer()
                }
                .padding(.horizontal, 24)
                
                Divider().background(Color.jillsNavy.opacity(0.1)).padding(.horizontal, 24)
                
                Text(detail.fullDetails)
                    .font(.system(size: 15))
                    .foregroundColor(.jillsNavy.opacity(0.85))
                    .lineSpacing(6)
                    .padding(.horizontal, 24)
                
                Spacer()
            }
            .background(Color.jillsCream)
            .presentationDetents([.fraction(0.35)])
            .presentationDragIndicator(.hidden)
        }
    }
    
    // Camera frame decoration path
    private var cameraFrameOverlay: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let fSize: CGFloat = 16
            
            Path { p in
                // Top Left
                p.move(to: CGPoint(x: fSize, y: 10))
                p.addLine(to: CGPoint(x: 10, y: 10))
                p.addLine(to: CGPoint(x: 10, y: fSize))
                
                // Top Right
                p.move(to: CGPoint(x: w - fSize, y: 10))
                p.addLine(to: CGPoint(x: w - 10, y: 10))
                p.addLine(to: CGPoint(x: w - 10, y: fSize))
                
                // Bottom Left
                p.move(to: CGPoint(x: fSize, y: h - 10))
                p.addLine(to: CGPoint(x: 10, y: h - 10))
                p.addLine(to: CGPoint(x: 10, y: h - fSize))
                
                // Bottom Right
                p.move(to: CGPoint(x: w - fSize, y: h - 10))
                p.addLine(to: CGPoint(x: w - 10, y: h - 10))
                p.addLine(to: CGPoint(x: w - 10, y: h - fSize))
            }
            .stroke(Color.white.opacity(0.4), lineWidth: 2)
        }
    }
    
    // Checkpoint Card helper
    private func checkpointCard(detail: CheckpointDetail, color: Color) -> some View {
        Button(action: {
            activeCheckpoint = detail
        }) {
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(color.opacity(0.12))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: detail.icon)
                        .font(.system(size: 18))
                        .foregroundColor(color)
                }
                
                Text(detail.title)
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(.jillsNavy)
                
                Text(detail.statusText)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(color)
                    .lineLimit(1)
            }
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity)
            .glassPane(cornerRadius: 20, opacity: 0.6, borderOpacity: 0.25)
        }
        .buttonStyle(TactileButtonStyle())
    }
    
    private var timeFormatter: DateFormatter {
        let f = DateFormatter()
        f.timeStyle = .medium
        return f
    }
}

#Preview {
    ChildDashboardView()
}
