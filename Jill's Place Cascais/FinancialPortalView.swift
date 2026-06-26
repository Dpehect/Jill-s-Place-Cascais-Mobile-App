//
//  FinancialPortalView.swift
//  Jill's Place Cascais
//
//  Created by Antigravity on 26.06.2026.
//

import SwiftUI

struct Invoice: Identifiable {
    let id = UUID()
    let invoiceNumber: String
    let description: String
    let amount: Double
    let dueDateString: String
    var isPaid: Bool
    let height: CGFloat // For masonry-style layout simulation
}

struct FinancialPortalView: View {
    @State private var invoices = [
        Invoice(invoiceNumber: "INV-2026-089", description: "Tuition Fees: July 2026", amount: 450.00, dueDateString: "30 June 2026", isPaid: false, height: 180),
        Invoice(invoiceNumber: "INV-2026-074", description: "Field Trip: Boca do Inferno", amount: 45.00, dueDateString: "15 June 2026", isPaid: true, height: 140),
        Invoice(invoiceNumber: "INV-2026-068", description: "School Meal Program", amount: 120.00, dueDateString: "01 June 2026", isPaid: true, height: 160),
        Invoice(invoiceNumber: "INV-2026-052", description: "Lego Club Material fee", amount: 25.00, dueDateString: "20 May 2026", isPaid: true, height: 130)
    ]
    
    @State private var selectedInvoice: Invoice? = nil
    @State private var paymentInProgress = false
    @State private var pulsePayButton = false
    
    var body: some View {
        ZStack {
            // Background
            Color.jillsCream.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // 1. Header with Depth-of-Field visual layers
                ZStack {
                    // Back layer: Colorful ocean gradient
                    LinearGradient(
                        colors: [Color.jillsNavy, Color.jillsTeal],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    
                    // Middle layer: Depth of field blur circles
                    Canvas { context, size in
                        context.fill(Path(ellipseIn: CGRect(x: 220, y: -50, width: 160, height: 160)), with: .color(Color.jillsElectricBlue.opacity(0.35)))
                        context.fill(Path(ellipseIn: CGRect(x: -20, y: 60, width: 120, height: 120)), with: .color(Color.jillsLightTeal.opacity(0.25)))
                    }
                    .blur(radius: 20)
                    
                    // Frosted glass overlay
                    VisualEffectBlur(material: .systemUltraThinMaterial)
                    
                    // Front layer: Account summaries
                    VStack(spacing: 12) {
                        Text("FINANCIAL PORTAL")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.jillsCream.opacity(0.6))
                            .kerning(3)
                        
                        VStack(spacing: 2) {
                            Text("€450.00")
                                .font(.system(size: 38, weight: .bold, design: .rounded))
                                .foregroundColor(.jillsCream)
                                .shadow(color: Color.black.opacity(0.15), radius: 4)
                            
                            Text("Total Outstanding Balance")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.jillsLightTeal)
                        }
                        
                        HStack(spacing: 40) {
                            miniStat(title: "Last Paid", value: "€185.00")
                            miniStat(title: "Billing Cycle", value: "Monthly")
                        }
                        .padding(.top, 8)
                    }
                    .padding(.top, 60)
                    .padding(.bottom, 20)
                }
                .frame(height: 220)
                .clipShape(RoundedCornerShape(radius: 32, corners: [.bottomLeft, .bottomRight]))
                .shadow(color: Color.jillsNavy.opacity(0.15), radius: 10, y: 5)
                
                // 2. Invoice Gallery List
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Invoices & Billing Statements")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundColor(.jillsNavy)
                            .padding(.top, 20)
                        
                        // Masonry Gallery (Simulated using two parallel columns)
                        HStack(alignment: .top, spacing: 16) {
                            // Column 1
                            VStack(spacing: 16) {
                                ForEach(leftColumnInvoices) { inv in
                                    invoiceCard(inv: inv)
                                }
                            }
                            
                            // Column 2
                            VStack(spacing: 16) {
                                ForEach(rightColumnInvoices) { inv in
                                    invoiceCard(inv: inv)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 80)
                }
            }
            
            // 3. Simulated Apple Pay bottom sheet
            if let inv = selectedInvoice {
                paymentSheetView(inv: inv)
                    .transition(.move(edge: .bottom))
                    .zIndex(10)
            }
        }
        .onAppear {
            // Trigger pulsing loop
            withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                pulsePayButton = true
            }
        }
    }
    
    // MARK: - Helpers
    
    private var leftColumnInvoices: [Invoice] {
        return invoices.enumerated().filter { $0.offset % 2 == 0 }.map { $0.element }
    }
    
    private var rightColumnInvoices: [Invoice] {
        return invoices.enumerated().filter { $0.offset % 2 != 0 }.map { $0.element }
    }
    
    private func miniStat(title: String, value: String) -> some View {
        VStack(spacing: 2) {
            Text(title)
                .font(.system(size: 10))
                .foregroundColor(.jillsCream.opacity(0.5))
            Text(value)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(.jillsCream)
        }
    }
    
    // Custom invoice card
    private func invoiceCard(inv: Invoice) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(inv.invoiceNumber)
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.jillsNavy.opacity(0.5))
                Spacer()
                
                // Status badge
                Text(inv.isPaid ? "PAID" : "DUE")
                    .font(.system(size: 9, weight: .black))
                    .foregroundColor(inv.isPaid ? .jillsGreen : .jillsCoral)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 3)
                    .background(inv.isPaid ? Color.jillsGreen.opacity(0.12) : Color.jillsCoral.opacity(0.12))
                    .cornerRadius(6)
            }
            
            Text(inv.description)
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .foregroundColor(.jillsNavy)
                .lineLimit(2)
            
            Spacer()
            
            Text("€\(String(format: "%.2f", inv.amount))")
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(.jillsNavy)
            
            if !inv.isPaid {
                // DUE STATE: Pulsing action button
                Button(action: {
                    withAnimation(.spring()) {
                        selectedInvoice = inv
                    }
                }) {
                    Text("Pay Now")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.jillsCream)
                        .frame(maxWidth: .infinity)
                        .frame(height: 34)
                        .background(Color.jillsElectricBlue)
                        .cornerRadius(8)
                        .scaleEffect(pulsePayButton ? 1.03 : 0.97)
                        .neonGlow(color: .jillsElectricBlue, radius: pulsePayButton ? 6 : 2)
                }
                .buttonStyle(TactileButtonStyle())
            } else {
                // PAID STATE: Soft glow styling
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.jillsGreen)
                    Text("Paid on time")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.jillsGreen)
                }
                .padding(.top, 4)
            }
        }
        .padding(.all, 14)
        .frame(height: inv.height)
        .glassPane(
            cornerRadius: 20,
            opacity: inv.isPaid ? 0.4 : 0.7,
            borderOpacity: inv.isPaid ? 0.15 : 0.35
        )
        // Inject Glow effect on paid invoices
        .neonGlow(color: inv.isPaid ? Color.jillsGreen.opacity(0.2) : Color.clear, radius: 4)
    }
    
    // Apple Pay simulator bottom sheet
    private func paymentSheetView(inv: Invoice) -> some View {
        ZStack(alignment: .bottom) {
            Color.black.opacity(0.5)
                .ignoresSafeArea()
                .onTapGesture {
                    selectedInvoice = nil
                }
            
            VStack(spacing: 24) {
                // Handle bar
                Capsule()
                    .fill(Color.white.opacity(0.3))
                    .frame(width: 40, height: 5)
                    .padding(.top, 8)
                
                HStack {
                    Image(systemName: "applepay")
                        .font(.system(size: 40))
                        .foregroundColor(.white)
                    Spacer()
                    Button("Cancel") {
                        selectedInvoice = nil
                    }
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.jillsCream.opacity(0.6))
                }
                .padding(.horizontal, 24)
                
                Divider().background(Color.white.opacity(0.2))
                
                VStack(spacing: 12) {
                    Text(inv.description)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.jillsCream)
                    
                    Text("€\(String(format: "%.2f", inv.amount))")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.jillsCream)
                }
                
                // Card details
                HStack(spacing: 14) {
                    Image(systemName: "creditcard.fill")
                        .font(.system(size: 20))
                        .foregroundColor(.jillsLightTeal)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Premium Card (•••• 9874)")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(.jillsCream)
                        Text("Billing Address: Cascais, PT")
                            .font(.system(size: 11))
                            .foregroundColor(.jillsCream.opacity(0.5))
                    }
                    Spacer()
                }
                .padding(.all, 14)
                .background(Color.white.opacity(0.08))
                .cornerRadius(12)
                .padding(.horizontal, 24)
                
                // Confirm action button (biometric simulator trigger)
                Button(action: {
                    paymentInProgress = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
                        paymentInProgress = false
                        // Update status to paid
                        if let index = invoices.firstIndex(where: { $0.id == inv.id }) {
                            invoices[index].isPaid = true
                        }
                        selectedInvoice = nil
                    }
                }) {
                    HStack(spacing: 12) {
                        if paymentInProgress {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .jillsNavy))
                            Text("Processing Biometrics...")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.jillsNavy)
                        } else {
                            Image(systemName: "faceid")
                                .font(.system(size: 20))
                                .foregroundColor(.jillsNavy)
                            Text("Double Click to Pay")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.jillsNavy)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(Color.jillsCream)
                    .cornerRadius(14)
                    .padding(.horizontal, 24)
                    .shadow(color: Color.jillsCream.opacity(0.3), radius: 8)
                }
                .buttonStyle(TactileButtonStyle())
                .disabled(paymentInProgress)
                
                Spacer().frame(height: 30)
            }
            .background(Color.jillsNavy)
            .cornerRadius(28)
        }
    }
}

// Rounded corner helper
struct RoundedCornerShape: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

#Preview {
    FinancialPortalView()
}
