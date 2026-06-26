//
//  SidebarView.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI

enum ActiveScreen: String, CaseIterable {
    case myChild = "My Child"
    case appointments = "Appointments"
    case gallery = "Gallery"
    case progress = "Progress"
    case billing = "Billing"
    case messages = "Messages"
    
    var icon: String {
        switch self {
        case .myChild: return "face.smiling"
        case .appointments: return "calendar.badge.clock"
        case .gallery: return "photo.on.rectangle.angled"
        case .progress: return "chart.bar.xaxis"
        case .billing: return "creditcard.and.123"
        case .messages: return "bubble.left.and.bubble.right"
        }
    }
    
    var subtitle: String {
        switch self {
        case .myChild: return "Active & checked-in"
        case .appointments: return "Next: Mon at 10:00 AM"
        case .gallery: return "3 new play photos"
        case .progress: return "85% developmental score"
        case .billing: return "1 invoice pending"
        case .messages: return "New chat from Miss Ana"
        }
    }
}

struct SidebarView: View {
    @Binding var isOpen: Bool
    @Binding var currentScreen: ActiveScreen
    
    var body: some View {
        ZStack(alignment: .leading) {
            // Dismissal dim background
            if isOpen {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                            isOpen = false
                        }
                    }
                    .transition(.opacity)
            }
            
            // Sidebar menu pane
            HStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 24) {
                    // Header Area
                    HStack(spacing: 16) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.jillsCream)
                            .background(Circle().fill(Color.jillsTeal))
                            .overlay(Circle().stroke(Color.jillsElectricBlue, lineWidth: 2))
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Clara Silva")
                                .font(.system(size: 18, weight: .bold, design: .rounded))
                                .foregroundColor(.jillsCream)
                            Text("Mother of Mateo")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.jillsCream.opacity(0.6))
                        }
                    }
                    .padding(.top, 40)
                    .padding(.horizontal, 20)
                    
                    Divider()
                        .background(Color.jillsCream.opacity(0.2))
                        .padding(.horizontal, 20)
                    
                    // Nav Items Scroll List
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(spacing: 16) {
                            ForEach(ActiveScreen.allCases, id: \.self) { screen in
                                Button(action: {
                                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                                        currentScreen = screen
                                        isOpen = false
                                    }
                                }) {
                                    HStack(spacing: 16) {
                                        // Left color-accented icon
                                        ZStack {
                                            Circle()
                                                .fill(
                                                    currentScreen == screen ? Color.jillsElectricBlue : Color.white.opacity(0.1)
                                                )
                                                .frame(width: 44, height: 44)
                                            
                                            Image(systemName: screen.icon)
                                                .font(.system(size: 20, weight: .semibold))
                                                .foregroundColor(currentScreen == screen ? .jillsNavy : .jillsLightTeal)
                                        }
                                        
                                        // Text fields
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(screen.rawValue)
                                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                                .foregroundColor(currentScreen == screen ? .jillsElectricBlue : .jillsCream)
                                            
                                            Text(screen.subtitle)
                                                .font(.system(size: 11, weight: .regular))
                                                .foregroundColor(.jillsCream.opacity(0.55))
                                                .lineLimit(1)
                                        }
                                        Spacer()
                                    }
                                    .padding(.all, 14)
                                    .glassPane(
                                        cornerRadius: 16,
                                        opacity: currentScreen == screen ? 0.16 : 0.08,
                                        borderOpacity: currentScreen == screen ? 0.3 : 0.1
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 16)
                                            .stroke(
                                                Color.jillsElectricBlue.opacity(currentScreen == screen ? 0.4 : 0.0),
                                                lineWidth: 1.5
                                            )
                                    )
                                    .shadow(color: Color.jillsElectricBlue.opacity(currentScreen == screen ? 0.15 : 0), radius: 6)
                                }
                                .buttonStyle(TactileButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 30)
                    }
                    
                    Spacer()
                    
                    // Footer branding
                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 6) {
                            AppIconView(size: 24, showBackground: false)
                            Text("JILL'S PLACE")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .kerning(2)
                                .foregroundColor(.jillsCream)
                        }
                        Text("Cascais, Portugal • Version 2.0")
                            .font(.system(size: 9))
                            .foregroundColor(.jillsCream.opacity(0.4))
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
                }
                .frame(width: 280)
                .background(
                    ZStack {
                        Color.jillsNavy
                        
                        // Wave/light gradient effect inside sidebar
                        LinearGradient(
                            colors: [Color.jillsTeal.opacity(0.3), Color.clear],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    }
                )
                .offset(x: isOpen ? 0 : -280)
                .shadow(color: Color.black.opacity(0.35), radius: 15, x: 5, y: 0)
                
                Spacer() // Pushes sidebar to the left
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ZStack {
        Color.jillsNavy.ignoresSafeArea()
        SidebarView(isOpen: .constant(true), currentScreen: .constant(.myChild))
    }
}
