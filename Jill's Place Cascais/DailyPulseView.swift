//
//  DailyPulseView.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI

struct DailyPulseView: View {
    @Binding var isSidebarOpen: Bool
    @Binding var currentScreen: ActiveScreen
    
    // Bottom Sheet states
    @State private var showBottomSheet = false
    
    // Island Status Bar expansion
    @State private var isIslandExpanded = false
    
    // Hero Transition states
    @Namespace private var heroAnimation
    @State private var selectedInsight: DailyInsight? = nil
    
    // Mock Checked-In State
    @AppStorage("isCheckedIn") private var isCheckedIn = true
    
    var body: some View {
        ZStack {
            // Background Layer
            Color.jillsCream.ignoresSafeArea()
            
            // Dynamic decorative blobs representing seaside proximity of Cascais
            VStack {
                HStack {
                    Circle()
                        .fill(Color.jillsLightTeal.opacity(0.12))
                        .frame(width: 250, height: 250)
                        .offset(x: -80, y: -40)
                    Spacer()
                }
                Spacer()
                HStack {
                    Spacer()
                    Circle()
                        .fill(Color.jillsTeal.opacity(0.06))
                        .frame(width: 300, height: 300)
                        .offset(x: 100, y: 100)
                }
            }
            .ignoresSafeArea()
            
            // Main Content Scroll
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 24) {
                    
                    // 1. Dynamic Island Contextual Status Bar
                    statusIslandView
                        .padding(.top, 10)
                    
                    // 2. Welcome Banner
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Mateo's Day")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(.jillsNavy)
                            Text("Friday, 26 June")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.jillsTeal.opacity(0.7))
                        }
                        Spacer()
                        
                        // Small Action Button to summon bottom sheet quick control
                        Button(action: { showBottomSheet = true }) {
                            Image(systemName: "slider.horizontal.3")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.jillsNavy)
                                .frame(width: 44, height: 44)
                                .glassPane(cornerRadius: 12, opacity: 0.1)
                        }
                        .buttonStyle(TactileButtonStyle())
                    }
                    .padding(.horizontal, 20)
                    
                    // 3. Carousel of Live Daily Insights
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Live Daily Insights")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsNavy)
                            .padding(.horizontal, 20)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 20) {
                                ForEach(DailyInsight.mocks) { insight in
                                    if selectedInsight?.id != insight.id {
                                        insightCardView(insight: insight)
                                            .matchedGeometryEffect(id: "insight-\(insight.id)", in: heroAnimation)
                                            .onTapGesture {
                                                withAnimation(.spring(response: 0.48, dampingFraction: 0.76)) {
                                                    selectedInsight = insight
                                                }
                                            }
                                    } else {
                                        // Placeholder structure to hold spatial alignment
                                        Color.clear.frame(width: 280, height: 350)
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.vertical, 8)
                        }
                    }
                    
                    // 4. Quick Actions
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Quick Actions")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsNavy)
                        
                        HStack(spacing: 16) {
                            quickActionButton(
                                icon: "person.badge.shield.checkmark",
                                title: "Security Gate",
                                subtitle: "FaceID & NFC",
                                color: .jillsElectricBlue,
                                action: { currentScreen = .myChild } // Maps child screen trigger
                            )
                            
                            quickActionButton(
                                icon: "calendar.badge.plus",
                                title: "Book Teacher",
                                subtitle: "Interactive slots",
                                color: .jillsTeal,
                                action: { currentScreen = .appointments }
                            )
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer().frame(height: 100) // Spacer for bottom bar overlap
                }
                .padding(.top, 60) // Safe Area buffer
            }
            
            // 5. Expandable Hero View (Floating layer)
            if let selected = selectedInsight {
                expandedInsightHero(selected)
                    .transition(.opacity)
                    .zIndex(10)
            }
            
            // Custom Header Navigation Overlay
            VStack {
                HStack {
                    Button(action: {
                        withAnimation(.spring(response: 0.45, dampingFraction: 0.7)) {
                            isSidebarOpen.toggle()
                        }
                    }) {
                        Image(systemName: "sidebar.left")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.jillsNavy)
                            .frame(width: 44, height: 44)
                            .glassPane(cornerRadius: 12, opacity: 0.12)
                    }
                    Spacer()
                    
                    // Top Logo Badge
                    HStack(spacing: 8) {
                        AppIconView(size: 30, showBackground: false)
                        Text("Jill's Place")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsNavy)
                    }
                    .padding(.horizontal, 14)
                    .frame(height: 44)
                    .glassPane(cornerRadius: 22, opacity: 0.08)
                    
                    Spacer()
                    
                    // Status Badge (Mini circular status)
                    Circle()
                        .fill(isCheckedIn ? Color.jillsGreen : Color.jillsCoral)
                        .frame(width: 12, height: 12)
                        .overlay(Circle().stroke(Color.white, lineWidth: 2))
                        .shadow(color: isCheckedIn ? Color.jillsGreen.opacity(0.4) : Color.jillsCoral.opacity(0.4), radius: 3)
                        .frame(width: 44, height: 44)
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                Spacer()
            }
        }
        // Expandable Fluid Bottom Sheet
        .sheet(isPresented: $showBottomSheet) {
            bottomSheetMenuView
                .presentationDetents([.fraction(0.35), .medium, .large])
                .presentationDragIndicator(.visible)
        }
    }
    
    // MARK: - Subviews
    
    // Dynamic Island-inspired status pill
    private var statusIslandView: some View {
        VStack(spacing: 0) {
            HStack {
                Image(systemName: isCheckedIn ? "checkmark.shield.fill" : "exclamationmark.shield.fill")
                    .foregroundColor(isCheckedIn ? .jillsGreen : .jillsCoral)
                    .font(.system(size: 16))
                    .neonGlow(color: isCheckedIn ? .jillsGreen : .jillsCoral, radius: 4)
                
                Text(isCheckedIn ? "Mateo: Checked-In" : "Mateo: Checked-Out")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(.jillsCream)
                
                Spacer()
                
                // Pulsing dot indicator
                if isCheckedIn {
                    Circle()
                        .fill(Color.jillsGreen)
                        .frame(width: 8, height: 8)
                        .neonGlow(color: .jillsGreen, radius: 5)
                        .padding(.trailing, 4)
                }
                
                Image(systemName: "chevron.down")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.jillsCream.opacity(0.6))
                    .rotationEffect(.degrees(isIslandExpanded ? 180 : 0))
            }
            .padding(.horizontal, 16)
            .frame(height: 52)
            
            if isIslandExpanded {
                VStack(alignment: .leading, spacing: 14) {
                    Divider().background(Color.white.opacity(0.2))
                    
                    HStack(spacing: 20) {
                        statusBadge(title: "Arrived", value: "08:42 AM", icon: "clock.fill")
                        statusBadge(title: "Temp", value: "36.4 °C", icon: "thermometer.medium")
                        statusBadge(title: "Classroom", value: "Ocean Room", icon: "house.fill")
                    }
                    
                    HStack {
                        Text("Authorized Pickup: Clara Silva (Mom)")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(.jillsCream.opacity(0.7))
                        Spacer()
                        
                        Button("Quick Gate Pass") {
                            currentScreen = .myChild
                        }
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.jillsElectricBlue)
                    }
                }
                .padding([.horizontal, .bottom], 16)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .background(Color.jillsNavy)
        .cornerRadius(24)
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.white.opacity(0.15), lineWidth: 1)
        )
        .shadow(color: Color.jillsNavy.opacity(0.2), radius: 10, x: 0, y: 5)
        .padding(.horizontal, 20)
        .onTapGesture {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                isIslandExpanded.toggle()
            }
        }
    }
    
    private func statusBadge(title: String, value: String, icon: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.jillsLightTeal)
                .font(.system(size: 14))
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 10))
                    .foregroundColor(.jillsCream.opacity(0.5))
                Text(value)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.jillsCream)
            }
        }
    }
    
    // Insights Carousel Card
    private func insightCardView(insight: DailyInsight) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            // Visual header representation (mock image/art frames)
            ZStack(alignment: .topTrailing) {
                LinearGradient(
                    colors: [insight.accentColor.opacity(0.4), insight.accentColor.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .frame(height: 180)
                
                // Content category label
                Text(insight.category)
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.jillsCream)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(insight.accentColor)
                    .cornerRadius(8)
                    .padding(14)
                
                // Dynamic graphics depending on type
                if insight.category == "Appointments" {
                    Image(systemName: "calendar.badge.clock")
                        .font(.system(size: 80))
                        .foregroundColor(Color.white.opacity(0.25))
                        .position(x: 140, y: 90)
                } else if insight.category == "Meals" {
                    Image(systemName: "fork.knife.circle")
                        .font(.system(size: 85))
                        .foregroundColor(Color.white.opacity(0.25))
                        .position(x: 140, y: 90)
                } else {
                    Canvas { context, size in
                        context.stroke(Path(CGRect(x: 20, y: 20, width: 80, height: 80)), with: .color(.white.opacity(0.2)), lineWidth: 10)
                        context.fill(Path(ellipseIn: CGRect(x: 90, y: 70, width: 60, height: 60)), with: .color(Color.jillsElectricBlue.opacity(0.4)))
                    }
                    .frame(width: 200, height: 180)
                }
            }
            
            // Text area
            VStack(alignment: .leading, spacing: 8) {
                Text(insight.title)
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(.jillsNavy)
                    .lineLimit(2)
                
                Text(insight.description)
                    .font(.system(size: 13))
                    .foregroundColor(.jillsTeal.opacity(0.75))
                    .lineLimit(2)
                
                Spacer()
                
                HStack {
                    Text("Read Insight")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(insight.accentColor)
                    Spacer()
                    Image(systemName: "arrow.right.circle.fill")
                        .foregroundColor(insight.accentColor)
                        .font(.system(size: 18))
                }
            }
            .padding(16)
        }
        .frame(width: 280, height: 340)
        .glassPane(cornerRadius: 24, opacity: 0.6, borderOpacity: 0.25)
        .shadow(color: Color.black.opacity(0.04), radius: 8, y: 4)
    }
    
    // Expanded Hero Details View
    private func expandedInsightHero(_ insight: DailyInsight) -> some View {
        ZStack {
            Color.jillsNavy.opacity(0.6)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                        selectedInsight = nil
                    }
                }
            
            VStack(spacing: 0) {
                // Large Hero Image Area
                ZStack(alignment: .topTrailing) {
                    LinearGradient(
                        colors: [insight.accentColor, insight.accentColor.opacity(0.3)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .frame(height: 240)
                    
                    // Close button
                    Button(action: {
                        withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                            selectedInsight = nil
                        }
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.jillsNavy)
                            .frame(width: 36, height: 36)
                            .background(Circle().fill(Color.jillsCream))
                            .padding(.top, 50)
                            .padding(.trailing, 20)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(insight.category.uppercased())
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(Color.white.opacity(0.7))
                        Text(insight.title)
                            .font(.system(size: 26, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsCream)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .position(x: 200, y: 150)
                }
                
                // Detailed Information
                VStack(alignment: .leading, spacing: 20) {
                    Text(insight.detailedBody)
                        .font(.system(size: 15))
                        .foregroundColor(.jillsNavy)
                        .lineSpacing(6)
                    
                    Spacer()
                    
                    // Call to Action
                    Button(action: {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                            selectedInsight = nil
                            if insight.category == "Appointments" {
                                currentScreen = .appointments
                            } else if insight.category == "Gallery" {
                                currentScreen = .gallery
                            }
                        }
                    }) {
                        Text(insight.category == "Appointments" ? "Manage Appointments" : "Go to Gallery")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsCream)
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(insight.accentColor)
                            .cornerRadius(16)
                            .shadow(color: insight.accentColor.opacity(0.4), radius: 8, y: 4)
                    }
                    .buttonStyle(TactileButtonStyle())
                }
                .padding(24)
                .background(Color.jillsCream)
            }
            .frame(maxWidth: 360, maxHeight: 600)
            .cornerRadius(32)
            .shadow(color: Color.black.opacity(0.25), radius: 20)
            .matchedGeometryEffect(id: "insight-\(insight.id)", in: heroAnimation)
        }
    }
    
    // Quick Action button helper
    private func quickActionButton(icon: String, title: String, subtitle: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(color.opacity(0.12))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(color)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(.jillsNavy)
                    Text(subtitle)
                        .font(.system(size: 11))
                        .foregroundColor(.jillsTeal.opacity(0.6))
                }
                Spacer()
            }
            .padding(.all, 14)
            .glassPane(cornerRadius: 20, opacity: 0.6, borderOpacity: 0.2)
        }
        .buttonStyle(TactileButtonStyle())
    }
    
    // Bottom Sheet contents containing quick controls
    private var bottomSheetMenuView: some View {
        ZStack {
            Color.jillsNavy.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 24) {
                // Header handles drag implicitly
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Daily Quick Controls")
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsCream)
                        Text("Jill's Place Smart Dashboard Hub")
                            .font(.system(size: 12))
                            .foregroundColor(.jillsLightTeal)
                    }
                    Spacer()
                    
                    Button("Done") {
                        showBottomSheet = false
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.jillsElectricBlue)
                }
                .padding(.top, 24)
                
                // Toggle checked in status manually to demonstrate the NFC gate pass state changes
                HStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Simulate School Presence")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.jillsCream)
                        Text("Toggles Dynamic Island & Security states")
                            .font(.system(size: 11))
                            .foregroundColor(.jillsCream.opacity(0.5))
                    }
                    Spacer()
                    
                    Toggle("", isOn: $isCheckedIn)
                        .toggleStyle(SwitchToggleStyle(tint: .jillsElectricBlue))
                        .labelsHidden()
                }
                .padding(14)
                .glassPane(cornerRadius: 16, opacity: 0.08)
                
                // Development progress snapshot
                VStack(alignment: .leading, spacing: 10) {
                    Text("Mateo's Activity Milestones Today")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.jillsCream.opacity(0.7))
                    
                    VStack(spacing: 12) {
                        milestoneRow(title: "Morning Circle Time (Social Integration)", completed: true)
                        milestoneRow(title: "Coastal Shell Art (Fine Motor Skills)", completed: true)
                        milestoneRow(title: "Portuguese Language Circle", completed: false)
                    }
                }
                
                Spacer()
            }
            .padding(.horizontal, 24)
        }
    }
    
    private func milestoneRow(title: String, completed: Bool) -> some View {
        HStack(spacing: 10) {
            Image(systemName: completed ? "checkmark.circle.fill" : "circle")
                .foregroundColor(completed ? .jillsGreen : .jillsCream.opacity(0.3))
                .font(.system(size: 16))
            
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(completed ? .jillsCream : .jillsCream.opacity(0.5))
            
            Spacer()
        }
    }
}

// MARK: - Models

struct DailyInsight: Identifiable {
    let id = UUID()
    let category: String
    let title: String
    let description: String
    let detailedBody: String
    let accentColor: Color
    
    static let mocks = [
        DailyInsight(
            category: "Appointments",
            title: "Meeting with Miss Ana",
            description: "Scheduled for 04:00 PM today. Discussing Mateo's developmental milestones.",
            detailedBody: "You have a scheduled parent-teacher check-in with Miss Ana in the Ocean room. We will review Mateo's fine motor progress, Portuguese language adaptation, and social play patterns. If you need to reschedule, please press the button below to view bookings.",
            accentColor: Color.jillsTeal
        ),
        DailyInsight(
            category: "Meals",
            title: "Today's Menu: Fish & Greens",
            description: "Fresh sea bass fillet cooked in olive oil with locally sourced Cascais garden broccoli.",
            detailedBody: "Our premium lunch plan today consists of fresh sea bass fillet rich in omega-3, paired with steam-cooked organic broccoli and mashed sweet potatoes. Prepared fully nut-free and allergy-safe by our in-house chef.",
            accentColor: Color.jillsElectricBlue
        ),
        DailyInsight(
            category: "Gallery",
            title: "A Photo from Playtime",
            description: "Mateo building a geometric lighthouse with the ocean blocks during morning play.",
            detailedBody: "Mateo collaborated with Sofia today to build a massive replica of the Santa Marta Lighthouse using soft shapes. He demonstrated excellent team dynamics, sharing blocks and explaining his structural ideas in mixed English and Portuguese.",
            accentColor: Color.jillsLightTeal
        )
    ]
}

#Preview {
    DailyPulseView(isSidebarOpen: .constant(false), currentScreen: .constant(.myChild))
}
