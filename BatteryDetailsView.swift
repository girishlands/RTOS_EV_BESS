import SwiftUI

// MARK: - Details Tab (Cell Telemetry & Battery Specs)
public struct BatteryDetailsView: View {
    @ObservedObject public var viewModel: DashboardViewModel
    
    public init(viewModel: DashboardViewModel) {
        self.viewModel = viewModel
    }
    
    public var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 20) {
                // Section Title
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("TELEMETRY & HARDWARE")
                            .font(.system(size: 9, weight: .bold, design: .monospaced))
                            .foregroundColor(VoltedgeTheme.textMuted)
                            .tracking(1.2)
                        
                        Text("Cell Telemetry & Pack Specs")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                    }
                    Spacer()
                    
                    Text("96S 2P LFP")
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .foregroundColor(.black)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.white)
                        .clipShape(Capsule())
                }
                .padding(.horizontal, 4)
                
                // Pack Level Electrical Hardware Card
                VStack(alignment: .leading, spacing: 14) {
                    Text("HIGH VOLTAGE PACK ARCHITECTURE")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundColor(VoltedgeTheme.textMuted)
                    
                    VStack(spacing: 10) {
                        SpecRow(title: "Pack Nominal Voltage", value: "\(String(format: "%.1f", viewModel.telemetry.packVoltage)) V")
                        SpecRow(title: "Pack Instant Current", value: "\(String(format: "%.1f", viewModel.telemetry.packCurrent)) A")
                        SpecRow(title: "Cell Voltage Delta", value: "\(String(format: "%.1f", viewModel.telemetry.cellDeltaMillivolts)) mV")
                        SpecRow(title: "Min / Max Cell Voltage", value: "\(String(format: "%.3f", viewModel.telemetry.minCellVoltage)) V / \(String(format: "%.3f", viewModel.telemetry.maxCellVoltage)) V")
                        SpecRow(title: "Insulation Resistance", value: "\(Int(viewModel.telemetry.insulationResistanceMegaOhms)) MΩ (Nominal > 100)")
                        SpecRow(title: "HV Contactors", value: "Pos: CLOSED | Neg: CLOSED")
                    }
                }
                .padding(16)
                .voltedgeCard()
                
                // Cell Group Voltage Matrix (16 groups)
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("CELL GROUP MATRIX (16 MODULE BLOCKS)")
                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                .foregroundColor(VoltedgeTheme.textMuted)
                            Text("Active Voltage Balancing Grid")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.white)
                        }
                        Spacer()
                        
                        Image(systemName: "square.grid.3x3.fill")
                            .foregroundColor(.white)
                    }
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 10) {
                        ForEach(viewModel.cellReadings) { cell in
                            CellBlockView(cell: cell)
                        }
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

// MARK: - Key-Value Specification Row
public struct SpecRow: View {
    public let title: String
    public let value: String
    
    public var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 13))
                .foregroundColor(VoltedgeTheme.textSecondary)
            Spacer()
            Text(value)
                .font(.system(size: 13, weight: .semibold, design: .monospaced))
                .foregroundColor(.white)
        }
        .padding(.vertical, 3)
    }
}

// MARK: - Cell Block Cell Grid Item
public struct CellBlockView: View {
    public let cell: CellGroupReading
    
    public var body: some View {
        VStack(spacing: 4) {
            HStack {
                Text(cell.groupName)
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .foregroundColor(VoltedgeTheme.textMuted)
                
                Spacer()
                
                if cell.isBalancing {
                    Circle()
                        .fill(VoltedgeTheme.statusGreen)
                        .frame(width: 5, height: 5)
                }
            }
            
            Text(String(format: "%.3f", cell.voltage))
                .font(.system(size: 13, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
            
            Text("\(String(format: "%.1f", cell.temperature))°C")
                .font(.system(size: 9, weight: .medium, design: .monospaced))
                .foregroundColor(VoltedgeTheme.textSecondary)
        }
        .padding(8)
        .background(VoltedgeTheme.cardElevated)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(cell.isBalancing ? Color.white.opacity(0.4) : VoltedgeTheme.border, lineWidth: 1)
        )
    }
}
