//
//  ChatAnnouncementsView.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI
import MapKit

struct ChatMessage: Identifiable {
    let id = UUID()
    let senderName: String
    let senderRole: String
    let messageText: String
    let timeString: String
    let isAnnouncement: Bool
    let isTripAnnouncement: Bool
}

struct ChatAnnouncementsView: View {
    @State private var selectedTab = 0 // 0: Announcements, 1: Direct Chat (Miss Ana)
    @State private var showTripDetails = false
    @State private var consentSigned = false
    @State private var chatText = ""
    
    // Map state for Boca do Inferno, Cascais
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 38.6914, longitude: -9.4309),
        span: MKCoordinateSpan(latitudeDelta: 0.015, longitudeDelta: 0.015)
    )
    
    // Mock locations for MK Map
    struct Place: Identifiable {
        let id = UUID()
        let name: String
        let latitude: Double
        let longitude: Double
    }
    
    let places = [
        Place(name: "Boca do Inferno Field Trip", latitude: 38.6914, longitude: -9.4309)
    ]
    
    // Message database
    @State private var messages = [
        ChatMessage(
            senderName: "Director Jill",
            senderRole: "School Director",
            messageText: "Welcome to our new communication portal! We are excited to keep you connected with the pulse of Cascais.",
            timeString: "Yesterday",
            isAnnouncement: true,
            isTripAnnouncement: false
        ),
        ChatMessage(
            senderName: "School Office",
            senderRole: "Administration",
            messageText: "Reminder: Next Wednesday is a national holiday. The campus will be closed. Enjoy your family time!",
            timeString: "09:15 AM",
            isAnnouncement: true,
            isTripAnnouncement: false
        ),
        ChatMessage(
            senderName: "Miss Ana",
            senderRole: "Lead Teacher",
            messageText: "🚨 SCHOOL TRIP ANNOUNCEMENT: We are organizing a sensory nature walk to Boca do Inferno, Cascais, next Friday. Please tap here to view the map, read instructions, and submit the consent form.",
            timeString: "10:30 AM",
            isAnnouncement: true,
            isTripAnnouncement: true
        )
    ]
    
    @State private var directMessages = [
        ChatMessage(
            senderName: "Miss Ana",
            senderRole: "Teacher",
            messageText: "Hi Clara! Mateo did wonderful in lunch today. He finished all his fish.",
            timeString: "11:00 AM",
            isAnnouncement: false,
            isTripAnnouncement: false
        ),
        ChatMessage(
            senderName: "Clara Silva",
            senderRole: "Parent",
            messageText: "That is amazing to hear! Thank you for the update.",
            timeString: "11:05 AM",
            isAnnouncement: false,
            isTripAnnouncement: false
        )
    ]
    
    var body: some View {
        ZStack {
            // Background
            Color.jillsCream.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header Segmented Control
                Picker("", selection: $selectedTab) {
                    Text("Announcements").tag(0)
                    Text("Direct: Miss Ana").tag(1)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal, 20)
                .padding(.top, 70) // Top offset for custom nav
                .padding(.bottom, 12)
                
                if selectedTab == 0 {
                    // ANNOUNCEMENTS THREAD
                    ScrollViewReader { proxy in
                        ScrollView(.vertical, showsIndicators: false) {
                            VStack(spacing: 16) {
                                ForEach(messages) { msg in
                                    if msg.isTripAnnouncement {
                                        // Trip Announcement Card
                                        tripAnnouncementRow(msg: msg)
                                            .id(msg.id)
                                    } else {
                                        standardAnnouncementRow(msg: msg)
                                            .id(msg.id)
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.vertical, 8)
                        }
                    }
                } else {
                    // DIRECT TEACHER CHAT
                    VStack(spacing: 0) {
                        ScrollViewReader { proxy in
                            ScrollView(.vertical, showsIndicators: false) {
                                VStack(spacing: 14) {
                                    ForEach(directMessages) { msg in
                                        directChatBubble(msg: msg)
                                    }
                                }
                                .padding(.horizontal, 20)
                                .padding(.vertical, 8)
                            }
                        }
                        
                        // Text Entry Area
                        HStack(spacing: 12) {
                            TextField("Type a message...", text: $chatText)
                                .padding(.horizontal, 16)
                                .frame(height: 44)
                                .background(Color.white.opacity(0.6))
                                .cornerRadius(22)
                                .overlay(RoundedRectangle(cornerRadius: 22).stroke(Color.jillsNavy.opacity(0.1), lineWidth: 1))
                            
                            Button(action: {
                                if !chatText.isEmpty {
                                    let newMsg = ChatMessage(
                                        senderName: "Clara Silva",
                                        senderRole: "Parent",
                                        messageText: chatText,
                                        timeString: "Now",
                                        isAnnouncement: false,
                                        isTripAnnouncement: false
                                    )
                                    withAnimation(.spring()) {
                                        directMessages.append(newMsg)
                                        chatText = ""
                                    }
                                }
                            }) {
                                Image(systemName: "paperplane.fill")
                                    .foregroundColor(.jillsCream)
                                    .frame(width: 44, height: 44)
                                    .background(Color.jillsElectricBlue)
                                    .clipShape(Circle())
                                    .shadow(color: Color.jillsElectricBlue.opacity(0.3), radius: 5)
                            }
                            .buttonStyle(TactileButtonStyle())
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(Color.white.opacity(0.3))
                    }
                }
            }
        }
    }
    
    // MARK: - Subviews
    
    private func standardAnnouncementRow(msg: ChatMessage) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(msg.senderName)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.jillsNavy)
                    Text(msg.senderRole)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(.jillsTeal)
                }
                Spacer()
                Text(msg.timeString)
                    .font(.system(size: 11))
                    .foregroundColor(.jillsNavy.opacity(0.4))
            }
            
            Text(msg.messageText)
                .font(.system(size: 13))
                .foregroundColor(.jillsNavy.opacity(0.85))
                .lineSpacing(4)
        }
        .padding(.all, 16)
        .glassPane(cornerRadius: 18, opacity: 0.6)
    }
    
    private func tripAnnouncementRow(msg: ChatMessage) -> some View {
        Button(action: {
            withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
                showTripDetails.toggle()
            }
        }) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(msg.senderName)
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.jillsNavy)
                        Text(msg.senderRole)
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(.jillsCoral)
                    }
                    Spacer()
                    Text(msg.timeString)
                        .font(.system(size: 11))
                        .foregroundColor(.jillsNavy.opacity(0.4))
                }
                
                Text(msg.messageText)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.jillsNavy.opacity(0.9))
                    .multilineTextAlignment(.leading)
                    .lineSpacing(4)
                
                // Destination details teaser
                HStack {
                    Image(systemName: "map.fill")
                        .foregroundColor(.jillsElectricBlue)
                    Text("Destination: Boca do Inferno, Cascais")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.jillsElectricBlue)
                    Spacer()
                    Image(systemName: showTripDetails ? "chevron.up.circle.fill" : "chevron.down.circle.fill")
                        .foregroundColor(.jillsElectricBlue)
                }
                .padding(.all, 10)
                .background(Color.jillsElectricBlue.opacity(0.1))
                .cornerRadius(12)
                
                if showTripDetails {
                    VStack(alignment: .leading, spacing: 16) {
                        Divider().background(Color.jillsNavy.opacity(0.1))
                        
                        // 1. MapView block
                        Map(coordinateRegion: $region, annotationItems: places) { place in
                            MapMarker(coordinate: CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude), tint: .jillsCoral)
                        }
                        .frame(height: 160)
                        .cornerRadius(14)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.jillsNavy.opacity(0.1), lineWidth: 1)
                        )
                        
                        // 2. Consent Form PDF simulator block
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: "doc.richtext.fill")
                                    .foregroundColor(.jillsTeal)
                                Text("Parental Consent Form PDF")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(.jillsNavy)
                                Spacer()
                                Text("V1.0")
                                    .font(.system(size: 10))
                                    .foregroundColor(.jillsTeal.opacity(0.6))
                            }
                            
                            Text("I hereby authorize Mateo to participate in the field trip to Boca do Inferno. Qualified staff and lifeguards will be present.")
                                .font(.system(size: 11))
                                .foregroundColor(.jillsTeal.opacity(0.8))
                                .multilineTextAlignment(.leading)
                            
                            Button(action: {
                                withAnimation(.spring()) {
                                    consentSigned.toggle()
                                }
                            }) {
                                HStack {
                                    Image(systemName: consentSigned ? "checkmark.seal.fill" : "pencil.line")
                                        .foregroundColor(consentSigned ? .jillsGreen : .jillsElectricBlue)
                                    Text(consentSigned ? "Signed & Authorized" : "Sign Consent Digitally")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(consentSigned ? .jillsGreen : .jillsElectricBlue)
                                }
                                .padding(.horizontal, 14)
                                .frame(height: 38)
                                .glassPane(cornerRadius: 10, opacity: 0.15)
                            }
                            .buttonStyle(TactileButtonStyle())
                        }
                        .padding(14)
                        .background(Color.white.opacity(0.5))
                        .cornerRadius(14)
                        
                        // 3. Direct Message Teacher Button
                        Button(action: {
                            withAnimation(.spring()) {
                                selectedTab = 1 // Switch to Direct Message tab
                            }
                        }) {
                            HStack {
                                Image(systemName: "bubble.left.fill")
                                Text("Ask Miss Ana a Question")
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(.jillsCream)
                            .padding(.horizontal, 16)
                            .frame(height: 44)
                            .background(Color.jillsNavy)
                            .cornerRadius(12)
                        }
                        .buttonStyle(TactileButtonStyle())
                    }
                    .transition(.opacity.combined(with: .move(edge: .top)))
                }
            }
            .padding(.all, 16)
            .glassPane(cornerRadius: 22, opacity: 0.7, borderOpacity: 0.3)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func directChatBubble(msg: ChatMessage) -> some View {
        let isMe = msg.senderName == "Clara Silva"
        
        return HStack {
            if isMe { Spacer() }
            
            VStack(alignment: isMe ? .trailing : .leading, spacing: 4) {
                Text(msg.messageText)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(isMe ? .jillsCream : .jillsNavy)
                    .padding(.all, 12)
                    .background(isMe ? Color.jillsNavy : Color.white.opacity(0.55))
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
                
                Text(msg.timeString)
                    .font(.system(size: 9))
                    .foregroundColor(.jillsNavy.opacity(0.4))
            }
            
            if !isMe { Spacer() }
        }
    }
}

#Preview {
    ChatAnnouncementsView()
}
