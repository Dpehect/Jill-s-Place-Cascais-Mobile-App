//
//  AppointmentsView.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI

struct AppointmentsView: View {
    @State private var selectedDate = Date()
    @State private var selectedTimeSlot: String? = nil
    @State private var showCalendarDetent = false
    @State private var bookingConfirmed = false
    @Namespace private var profileNamespace
    
    // List of interactive time slots
    let timeSlots = ["09:00 AM", "10:30 AM", "11:00 AM", "01:30 PM", "03:00 PM", "04:30 PM"]
    
    var body: some View {
        ZStack {
            // Background
            Color.jillsCream.ignoresSafeArea()
            
            VStack(spacing: 24) {
                // 1. Top Bar: Parent-to-Teacher Photo Morph (Matched Geometry)
                HStack {
                    if !bookingConfirmed {
                        // PRE-BOOKING STATE: Separated profiles
                        HStack {
                            // Parent Profile
                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .frame(width: 48, height: 48)
                                .foregroundColor(.jillsCream)
                                .background(Circle().fill(Color.jillsTeal))
                                .matchedGeometryEffect(id: "parent-photo", in: profileNamespace)
                                .overlay(Circle().stroke(Color.jillsNavy, lineWidth: 1.5))
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Clara Silva")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.jillsNavy)
                                Text("Parent")
                                    .font(.system(size: 11))
                                    .foregroundColor(.jillsTeal.opacity(0.6))
                            }
                        }
                        
                        Spacer()
                        
                        // Connecting indicator
                        Image(systemName: "arrow.left.and.right")
                            .foregroundColor(.jillsTeal.opacity(0.3))
                            .font(.system(size: 14))
                        
                        Spacer()
                        
                        // Teacher Profile
                        HStack {
                            VStack(alignment: .trailing, spacing: 2) {
                                Text("Miss Ana")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.jillsNavy)
                                Text("Ocean Room Teacher")
                                    .font(.system(size: 11))
                                    .foregroundColor(.jillsTeal.opacity(0.6))
                            }
                            
                            Image(systemName: "person.crop.circle.badge.checkmark")
                                .resizable()
                                .frame(width: 48, height: 48)
                                .foregroundColor(.jillsCream)
                                .background(Circle().fill(Color.jillsElectricBlue))
                                .matchedGeometryEffect(id: "teacher-photo", in: profileNamespace)
                                .overlay(Circle().stroke(Color.jillsNavy, lineWidth: 1.5))
                        }
                    } else {
                        // CONFIRMED BOOKING STATE: Morphed/Merged profiles
                        Spacer()
                        
                        HStack(spacing: -12) {
                            // Parent
                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .frame(width: 56, height: 56)
                                .foregroundColor(.jillsCream)
                                .background(Circle().fill(Color.jillsTeal))
                                .matchedGeometryEffect(id: "parent-photo", in: profileNamespace)
                                .overlay(Circle().stroke(Color.white, lineWidth: 2))
                                .shadow(color: Color.black.opacity(0.1), radius: 3)
                            
                            // Teacher
                            Image(systemName: "person.crop.circle.badge.checkmark")
                                .resizable()
                                .frame(width: 56, height: 56)
                                .foregroundColor(.jillsCream)
                                .background(Circle().fill(Color.jillsElectricBlue))
                                .matchedGeometryEffect(id: "teacher-photo", in: profileNamespace)
                                .overlay(Circle().stroke(Color.white, lineWidth: 2))
                                .shadow(color: Color.black.opacity(0.15), radius: 3)
                        }
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Meeting Confirmed!")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundColor(.jillsGreen)
                                .neonGlow(color: .jillsGreen, radius: 4)
                            
                            Text("Miss Ana & Clara • \(formattedDate(selectedDate))")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.jillsNavy.opacity(0.7))
                        }
                        .padding(.leading, 12)
                        
                        Spacer()
                    }
                }
                .padding(.all, 16)
                .glassPane(cornerRadius: 24, opacity: 0.7, borderOpacity: 0.25)
                .padding(.horizontal, 20)
                .padding(.top, 70) // Top spacing for custom nav
                
                if !bookingConfirmed {
                    // MAIN BOOKING INTERFACE
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(spacing: 24) {
                            
                            // Calendar Selection Trigger Card
                            Button(action: { showCalendarDetent = true }) {
                                HStack(spacing: 16) {
                                    ZStack {
                                        Circle()
                                            .fill(Color.jillsTeal.opacity(0.1))
                                            .frame(width: 50, height: 50)
                                        Image(systemName: "calendar")
                                            .font(.system(size: 22))
                                            .foregroundColor(.jillsTeal)
                                    }
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Select Meeting Date")
                                            .font(.system(size: 15, weight: .bold, design: .rounded))
                                            .foregroundColor(.jillsNavy)
                                        Text(formattedDate(selectedDate))
                                            .font(.system(size: 13, weight: .medium))
                                            .foregroundColor(.jillsElectricBlue)
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundColor(.jillsNavy.opacity(0.4))
                                }
                                .padding(.all, 16)
                                .glassPane(cornerRadius: 22, opacity: 0.6)
                            }
                            .buttonStyle(TactileButtonStyle())
                            
                            // Time Slot Selection Grid
                            VStack(alignment: .leading, spacing: 14) {
                                Text("Interactive Time Slots")
                                    .font(.system(size: 18, weight: .bold, design: .rounded))
                                    .foregroundColor(.jillsNavy)
                                
                                Text("Tap a slot to select. Buttons tilt dynamically when pressed.")
                                    .font(.system(size: 12))
                                    .foregroundColor(.jillsTeal.opacity(0.6))
                                
                                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                                    ForEach(timeSlots, id: \.self) { slot in
                                        Button(action: {
                                            selectedTimeSlot = slot
                                        }) {
                                            HStack {
                                                Spacer()
                                                VStack(spacing: 4) {
                                                    Text(slot)
                                                        .font(.system(size: 16, weight: .bold, design: .rounded))
                                                        .foregroundColor(selectedTimeSlot == slot ? .jillsCream : .jillsNavy)
                                                    
                                                    Text("Available")
                                                        .font(.system(size: 10, weight: .medium))
                                                        .foregroundColor(selectedTimeSlot == slot ? .jillsCream.opacity(0.7) : .jillsGreen)
                                                }
                                                Spacer()
                                            }
                                            .padding(.vertical, 16)
                                            .background(
                                                selectedTimeSlot == slot ? Color.jillsElectricBlue : Color.white.opacity(0.4)
                                            )
                                            .cornerRadius(18)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 18)
                                                    .stroke(
                                                        selectedTimeSlot == slot ? Color.jillsElectricBlue : Color.white.opacity(0.2),
                                                        lineWidth: 1.5
                                                    )
                                            )
                                            .shadow(color: selectedTimeSlot == slot ? Color.jillsElectricBlue.opacity(0.3) : Color.clear, radius: 8)
                                        }
                                        .buttonStyle(TactileButtonStyle())
                                        .tactileTilt() // Dynamic Physics 3D Tilt Modifier
                                    }
                                }
                            }
                            
                            // Confirm Button
                            Button(action: {
                                if selectedTimeSlot != nil {
                                    withAnimation(.spring(response: 0.7, dampingFraction: 0.8)) {
                                        bookingConfirmed = true
                                    }
                                }
                            }) {
                                Text("Confirm Booking")
                                    .font(.system(size: 16, weight: .bold, design: .rounded))
                                    .foregroundColor(.jillsCream)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 54)
                                    .background(selectedTimeSlot != nil ? Color.jillsNavy : Color.jillsNavy.opacity(0.3))
                                    .cornerRadius(18)
                                    .shadow(color: Color.jillsNavy.opacity(selectedTimeSlot != nil ? 0.3 : 0), radius: 8, y: 4)
                            }
                            .disabled(selectedTimeSlot == nil)
                            .padding(.top, 16)
                        }
                        .padding(.horizontal, 20)
                    }
                } else {
                    // SUCCESS CONFIRMATION STATE
                    VStack(spacing: 30) {
                        Spacer()
                        
                        // Sensory feedback graphic
                        ZStack {
                            Circle()
                                .fill(Color.jillsGreen.opacity(0.12))
                                .frame(width: 140, height: 140)
                                .scaleEffect(1.2)
                            
                            Circle()
                                .fill(Color.jillsGreen.opacity(0.2))
                                .frame(width: 110, height: 110)
                            
                            Image(systemName: "calendar.badge.checkmark")
                                .font(.system(size: 48))
                                .foregroundColor(.jillsGreen)
                                .neonGlow(color: .jillsGreen, radius: 8)
                        }
                        
                        VStack(spacing: 12) {
                            Text("All Set for School!")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.jillsNavy)
                            
                            Text("A calendar invitation and notification have been sent to you and Miss Ana. We look forward to meeting you at our Cascais campus.")
                                .font(.system(size: 14))
                                .foregroundColor(.jillsTeal.opacity(0.7))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 20)
                        }
                        .glassPane(cornerRadius: 24, opacity: 0.6)
                        .padding(.horizontal, 20)
                        
                        Spacer()
                        
                        // Re-book / Reset Demo Button
                        Button(action: {
                            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                                bookingConfirmed = false
                                selectedTimeSlot = nil
                            }
                        }) {
                            Text("Book Another Session")
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.jillsNavy)
                                .frame(maxWidth: .infinity)
                                .frame(height: 52)
                                .glassPane(cornerRadius: 16, opacity: 0.15)
                        }
                        .buttonStyle(TactileButtonStyle())
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                    }
                }
            }
        }
        // Custom Calendar Detent Modal
        .sheet(isPresented: $showCalendarDetent) {
            VStack(spacing: 20) {
                HStack {
                    Text("Select Booking Date")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundColor(.jillsNavy)
                    Spacer()
                    Button("Done") {
                        showCalendarDetent = false
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.jillsElectricBlue)
                }
                .padding([.top, .horizontal], 20)
                
                DatePicker("Meeting Date", selection: $selectedDate, displayedComponents: [.date])
                    .datePickerStyle(GraphicalDatePickerStyle())
                    .accentColor(.jillsElectricBlue)
                    .padding(.horizontal, 10)
                
                Spacer()
            }
            .background(Color.jillsCream)
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        return formatter.string(from: date)
    }
}

#Preview {
    AppointmentsView()
}
