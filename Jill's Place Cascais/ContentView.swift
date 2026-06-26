//
//  ContentView.swift
//  Jill's Place Cascais
//
//  Created by Yunus Emre Gürlek on 26.06.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var isSplashFinished = false
    @State private var isSidebarOpen = false
    @State private var currentScreen: ActiveScreen = .myChild // Default selected sidebar category
    @State private var currentTab: TabItem = .pulse          // Active tab route
    @State private var showSecurityGate = false
    @State private var showShowcasePanel = false
    @State private var isAutoplayActive = true
    
    // Gallery images mock structure
    let galleryImages = [
        "ocean", "paintpalette", "figure.2.and.child.holdinghands", "beach.umbrella.fill", "sun.max.fill", "sparkles"
    ]
    
    enum TabItem {
        case pulse, dashboard, appointments, messages, billing, gallery
        
        var icon: String {
            switch self {
            case .pulse: return "waveform.path.ecg"
            case .dashboard: return "face.smiling"
            case .appointments: return "calendar"
            case .messages: return "bubble.left.and.bubble.right"
            case .billing: return "creditcard"
            case .gallery: return "photo.on.rectangle"
            }
        }
        
        var name: String {
            switch self {
            case .pulse: return "Pulse"
            case .dashboard: return "Child"
            case .appointments: return "Book"
            case .messages: return "Chat"
            case .billing: return "Bills"
            case .gallery: return "Gallery"
            }
        }
    }
    
    var body: some View {
        ZStack {
            if !isSplashFinished {
                // Splash screen sequence on start
                SplashScreenView(isFinished: $isSplashFinished)
                    .transition(.opacity)
            } else {
                // Main Application Hub
                ZStack {
                    Color.jillsCream.ignoresSafeArea()
                    
                    // Main Routing Container based on active tab and sidebar selection
                    ZStack {
                        switch currentTab {
                        case .pulse:
                            DailyPulseView(isSidebarOpen: $isSidebarOpen, currentScreen: $currentScreen)
                        case .dashboard:
                            ChildDashboardView()
                        case .appointments:
                            AppointmentsView()
                        case .messages:
                            ChatAnnouncementsView()
                        case .billing:
                            FinancialPortalView()
                        case .gallery:
                            galleryView
                        }
                    }
                    // Sync sidebar selection to corresponding tabs
                    .onChange(of: currentScreen) { newScreen in
                        switch newScreen {
                        case .myChild: currentTab = .dashboard
                        case .appointments: currentTab = .appointments
                        case .gallery: currentTab = .gallery
                        case .progress: currentTab = .dashboard // points to progress charts in dashboard
                        case .billing: currentTab = .billing
                        case .messages: currentTab = .messages
                        }
                    }
                    
                    // 1. Premium Glassmorphic Bottom TabBar overlaying content
                    VStack {
                        Spacer()
                        HStack(spacing: 0) {
                            tabButton(for: .pulse)
                            tabButton(for: .dashboard)
                            tabButton(for: .appointments)
                            tabButton(for: .messages)
                            tabButton(for: .billing)
                            tabButton(for: .gallery)
                        }
                        .padding(.vertical, 10)
                        .padding(.horizontal, 14)
                        .glassPane(cornerRadius: 28, opacity: 0.16, borderOpacity: 0.3)
                        .padding(.horizontal, 16)
                        .padding(.bottom, 12)
                    }
                    .ignoresSafeArea(.keyboard, edges: .bottom)
                    
                    // 2. Spring-based Sidebar Navigation Menu (Left-anchored)
                    SidebarView(isOpen: $isSidebarOpen, currentScreen: $currentScreen)
                        .zIndex(20)
                    
                    // 3. Floating Showcase Control Deck Badge (Bottom-Right)
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            Button(action: {
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
                                    showShowcasePanel.toggle()
                                }
                            }) {
                                ZStack {
                                    Circle()
                                        .fill(Color.jillsNavy)
                                        .frame(width: 50, height: 50)
                                        .shadow(color: Color.jillsElectricBlue.opacity(0.4), radius: 8)
                                    
                                    Image(systemName: "sparkles")
                                        .font(.system(size: 20, weight: .bold))
                                        .foregroundColor(.jillsElectricBlue)
                                }
                            }
                            .buttonStyle(TactileButtonStyle())
                            .padding(.trailing, 20)
                            .padding(.bottom, 80) // above the tabbar
                        }
                    }
                    .zIndex(25)
                    
                    // 4. Showcase Control Deck Overlay Sheet
                    if showShowcasePanel {
                        showcasePanelOverlay
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                            .zIndex(30)
                    }
                    
                    // 5. Security Gate Flow Card Modal overlay
                    if showSecurityGate {
                        SecurityGateView(isPresented: $showSecurityGate)
                            .transition(.opacity)
                            .zIndex(40)
                    }
                }
            }
        }
        .onAppear {
            runAutoplayShowcase()
        }
    }
    
    // MARK: - Subviews
    
    // Tab Button Helper
    private func tabButton(for item: TabItem) -> some View {
        Button(action: {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                currentTab = item
            }
        }) {
            VStack(spacing: 4) {
                Image(systemName: item.icon)
                    .font(.system(size: 18, weight: currentTab == item ? .bold : .medium))
                    .foregroundColor(currentTab == item ? .jillsElectricBlue : .jillsTeal.opacity(0.7))
                    .frame(height: 24)
                
                Text(item.name)
                    .font(.system(size: 10, weight: currentTab == item ? .bold : .semibold, design: .rounded))
                    .foregroundColor(currentTab == item ? .jillsElectricBlue : .jillsTeal.opacity(0.7))
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(TactileButtonStyle())
    }
    
    // Gallery Grid View
    private var galleryView: some View {
        ZStack {
            Color.jillsCream.ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Mateo's Cascais Gallery")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(.jillsNavy)
                        .padding(.horizontal, 20)
                        .padding(.top, 70)
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(0..<6) { index in
                            VStack(alignment: .leading, spacing: 10) {
                                // Stylized graphic frame for sandbox photo
                                ZStack {
                                    LinearGradient(
                                        colors: [Color.jillsTeal.opacity(0.3), Color.jillsElectricBlue.opacity(0.1)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                    
                                    Image(systemName: galleryImages[index])
                                        .font(.system(size: 40))
                                        .foregroundColor(.white.opacity(0.6))
                                }
                                .frame(height: 140)
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                                )
                                
                                Text("Lighthouse Activities")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(.jillsNavy)
                                Text("June 26, 2026")
                                    .font(.system(size: 10))
                                    .foregroundColor(.jillsTeal.opacity(0.6))
                            }
                            .padding(.all, 10)
                            .glassPane(cornerRadius: 20)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 100)
                }
            }
        }
    }
    
    // Showcase Control Deck
    private var showcasePanelOverlay: some View {
        ZStack(alignment: .bottom) {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation(.spring()) {
                        showShowcasePanel = false
                    }
                }
            
            VStack(spacing: 24) {
                Capsule()
                    .fill(Color.white.opacity(0.3))
                    .frame(width: 40, height: 5)
                    .padding(.top, 8)
                
                HStack {
                    Image(systemName: "sparkles")
                        .foregroundColor(.jillsElectricBlue)
                        .font(.system(size: 22))
                    Text("Showcase Controller")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundColor(.jillsCream)
                    Spacer()
                    Button("Close") {
                        withAnimation(.spring()) {
                            showShowcasePanel = false
                        }
                    }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.jillsLightTeal)
                }
                .padding(.horizontal, 24)
                
                Divider().background(Color.white.opacity(0.15)).padding(.horizontal, 24)
                
                VStack(spacing: 16) {
                    // Replay Splash
                    showcasePanelRow(
                        title: "Re-trigger Portuguese Splash Screen",
                        subtitle: "Cascading Azulejos to logo morph sequence",
                        icon: "arrow.counterclockwise.circle.fill",
                        action: {
                            showShowcasePanel = false
                            withAnimation {
                                isSplashFinished = false
                            }
                        }
                    )
                    
                    // Summon Security Gate
                    showcasePanelRow(
                        title: "Summon NFC Security Gate Pass",
                        subtitle: "Trigger FaceID Scan & biometric stamps",
                        icon: "key.fill",
                        action: {
                            showShowcasePanel = false
                            withAnimation(.spring()) {
                                showSecurityGate = true
                            }
                        }
                    )
                }
                .padding(.horizontal, 24)
                
                Spacer().frame(height: 30)
            }
            .background(Color.jillsNavy)
            .cornerRadius(28)
            .overlay(
                RoundedRectangle(cornerRadius: 28)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1.5)
            )
        }
    }
    
    private func showcasePanelRow(title: String, subtitle: String, icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.08))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: icon)
                        .font(.system(size: 18))
                        .foregroundColor(.jillsElectricBlue)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.jillsCream)
                    Text(subtitle)
                        .font(.system(size: 11))
                        .foregroundColor(.jillsCream.opacity(0.55))
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(.jillsCream.opacity(0.3))
            }
            .padding(.all, 12)
            .background(Color.white.opacity(0.04))
            .cornerRadius(16)
        }
        .buttonStyle(TactileButtonStyle())
    }
    
    private func runAutoplayShowcase() {
        guard isAutoplayActive else { return }
        
        // Time 0.0s: Splash is running
        
        // Time 4.2s: Splash finishes, show Home screen
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.2) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                isSplashFinished = true
                currentTab = .pulse
            }
        }
        
        // Time 9.0s: Switch to Child Dashboard (progress & live stream)
        DispatchQueue.main.asyncAfter(deadline: .now() + 9.0) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentTab = .dashboard
            }
        }
        
        // Time 14.0s: Switch to Appointments
        DispatchQueue.main.asyncAfter(deadline: .now() + 14.0) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentTab = .appointments
            }
        }
        
        // Time 19.0s: Switch to Chat/Announcements
        DispatchQueue.main.asyncAfter(deadline: .now() + 19.0) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentTab = .messages
            }
        }
        
        // Time 24.0s: Switch to Financial Portal
        DispatchQueue.main.asyncAfter(deadline: .now() + 24.0) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentTab = .billing
            }
        }
        
        // Time 29.0s: Switch to Gallery
        DispatchQueue.main.asyncAfter(deadline: .now() + 29.0) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentTab = .gallery
            }
        }
        
        // Time 33.0s: Open Security Gate Modal Flow
        DispatchQueue.main.asyncAfter(deadline: .now() + 33.0) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                showSecurityGate = true
            }
        }
        
        // Time 39.0s: Dismiss Security Gate & end autoplay
        DispatchQueue.main.asyncAfter(deadline: .now() + 39.0) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                showSecurityGate = false
                isAutoplayActive = false
                currentTab = .pulse // return to home
            }
        }
    }
}

#Preview {
    ContentView()
}
