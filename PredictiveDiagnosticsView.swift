import SwiftUI

// MARK: - Predictive Diagnostics & Power Delivery (PD) Tab
public struct PredictiveDiagnosticsView: View {
    @ObservedObject public var viewModel: DashboardViewModel
    
    public init(viewModel: DashboardViewModel) {
        self.viewModel = viewModel
    }
    
    public var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 20) {
                // Section Title Card
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("PREDICTIVE DIAGNOSTICS")
                            .font(.system(size: 9, weight: .bold, design: .monospaced))
                            .foregroundColor(VoltedgeTheme.textMuted)
                            .tracking(1.2)
                        
                        Text("Power Delivery & AI Prognostics")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                    }
                    Spacer()
                    
                    // Safety Rating
                    Text("ASIL-D SAFE")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundColor(.black)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.white)
                        .clipShape(Capsule())
                }
                .padding(.horizontal, 4)
                
                // Real-time Power Flow Card
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Text("INSTANTANEOUS POWER FLOW")
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(VoltedgeTheme.textMuted)
                        Spacer()
                        Image(systemName: "bolt.horizontal.fill")
                            .foregroundColor(.white)
                    }
                    
                    HStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("18.4 kW")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                            Text("Discharge Rate")
                                .font(.system(size: 11))
                                .foregroundColor(VoltedgeTheme.textSecondary)
                        }
                        
                        Divider().frame(height: 36).background(VoltedgeTheme.border)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("89%")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(VoltedgeTheme.statusGreen)
                            Text("Regen Efficiency")
                                .font(.system(size: 11))
                                .foregroundColor(VoltedgeTheme.textSecondary)
                        }
                    }
                    
                    // Power bars simulation
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Dynamic Load Distribution")
                            .font(.system(size: 10, weight: .semibold, design: .monospaced))
                            .foregroundColor(VoltedgeTheme.textMuted)
                        
                        GeometryReader { geo in
                            HStack(spacing: 3) {
                                ForEach(0..<18, id: \.self) { i in
                                    Rectangle()
                                        .fill(i < 11 ? Color.white : VoltedgeTheme.surfaceHighlight)
                                        .frame(height: 18)
                                        .clipShape(RoundedRectangle(cornerRadius: 2))
                                }
                            }
                        }
                        .frame(height: 18)
                    }
                }
                .padding(16)
                .voltedgeCard()
                
                // Thermal Runaway Risk AI Assessment
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("AI THERMAL PROGNOSTICS")
                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                .foregroundColor(VoltedgeTheme.textMuted)
                            Text("Thermal Runaway Risk: 0.02%")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(VoltedgeTheme.statusGreen)
                        }
                        Spacer()
                        Image(systemName: "shield.lefthalf.filled.badge.checkmark")
                            .font(.system(size: 22))
                            .foregroundColor(.white)
                    }
                    
                    Text("Liquid cooling system operating at nominal flow. Cell core temperature variance across all 96 modules is within ±0.4°C threshold.")
                        .font(.system(size: 13))
                        .foregroundColor(VoltedgeTheme.textSecondary)
                        .lineSpacing(3)
                }
                .padding(16)
                .voltedgeCard()
                
                // Diagnostic Trouble Codes (DTC)
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("ON-BOARD DIAGNOSTIC CODES")
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(VoltedgeTheme.textMuted)
                        Spacer()
                        Text("0 ACTIVE FAULTS")
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(VoltedgeTheme.statusGreen)
                    }
                    
                    HStack(spacing: 12) {
                        DTCPill(code: "BMS-P0A1F", description: "Internal Controller - OK")
                        DTCPill(code: "BMS-P0B3C", description: "HV Isolation - OK")
                    }
                }
                .padding(16)
                .voltedgeCard()
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 32)
        }
        .background(Color.black.ignoresSafeArea())
    }
}

public struct DTCPill: View {
    public let code: String
    public let description: String
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(code)
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
            Text(description)
                .font(.system(size: 10))
                .foregroundColor(VoltedgeTheme.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(10)
        .background(VoltedgeTheme.cardElevated)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8).stroke(VoltedgeTheme.border, lineWidth: 1)
        )
    }
}
