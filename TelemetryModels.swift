import Foundation

// MARK: - Battery Health Enums
public enum HealthStatus: String, CaseIterable, Codable {
    case optimal = "Optimal"
    case good = "Good"
    case fair = "Fair"
    case checkRequired = "Service Needed"
    
    public var badgeColorHex: String {
        switch self {
        case .optimal, .good: return "#00E676"
        case .fair: return "#FFB74D"
        case .checkRequired: return "#FF5252"
        }
    }
}

public enum ConnectionState: String, Codable {
    case connected = "Connected"
    case syncing = "Syncing"
    case offline = "Offline"
}

// MARK: - Core BMS Telemetry Model
public struct BMSTelemetry: Codable {
    public var stateOfCharge: Double            // % e.g. 82.0
    public var stateOfHealth: Double            // % e.g. 96.0
    public var healthStatus: HealthStatus
    public var estimatedRangeKm: Int            // e.g. 315 km
    public var packCapacityKwh: Double          // e.g. 35.0 kWh
    public var energyRemainingKwh: Double       // e.g. 28.7 kWh
    
    // Electrical Specs
    public var packVoltage: Double              // Volts e.g. 372.4
    public var packCurrent: Double              // Amperes e.g. -14.2 (discharge)
    public var packTemperature: Double          // °C e.g. 29.4
    public var cellDeltaMillivolts: Double      // mV e.g. 12.0
    public var minCellVoltage: Double           // V e.g. 3.876
    public var maxCellVoltage: Double           // V e.g. 3.888
    public var cycleCount: Int                  // e.g. 248
    public var insulationResistanceMegaOhms: Double // MΩ e.g. 520
    public var isCellBalancingActive: Bool
    
    // Predictive Service Specs
    public var nextInspectionDays: Int          // e.g. 45
    public var nextInspectionKm: Int            // e.g. 1200
    public var totalOdometerKm: Int             // e.g. 18450
    public var firmwareVersion: String          // "v3.4.12-PROD"
    public var vehicleVin: String               // "MAT92810X7K019482"
    public var vehicleModel: String             // "Tata Punch.ev"
    public var vehicleVariant: String           // "Empowered+ Long Range"
    public var connectionState: ConnectionState
    
    public static var previewData: BMSTelemetry {
        BMSTelemetry(
            stateOfCharge: 82.0,
            stateOfHealth: 96.0,
            healthStatus: .optimal,
            estimatedRangeKm: 315,
            packCapacityKwh: 35.0,
            energyRemainingKwh: 28.7,
            packVoltage: 372.4,
            packCurrent: -14.2,
            packTemperature: 29.4,
            cellDeltaMillivolts: 12.0,
            minCellVoltage: 3.876,
            maxCellVoltage: 3.888,
            cycleCount: 248,
            insulationResistanceMegaOhms: 520.0,
            isCellBalancingActive: true,
            nextInspectionDays: 45,
            nextInspectionKm: 1200,
            totalOdometerKm: 18450,
            firmwareVersion: "v3.4.12-PROD",
            vehicleVin: "MAT92810X7K019482",
            vehicleModel: "Tata Punch.ev",
            vehicleVariant: "Empowered+ Long Range",
            connectionState: .connected
        )
    }
}

// MARK: - Individual Cell Group Reading
public struct CellGroupReading: Identifiable, Codable {
    public let id: Int
    public let groupName: String
    public let voltage: Double
    public let temperature: Double
    public let isBalancing: Bool
    
    public static var sampleCells: [CellGroupReading] {
        (1...16).map { idx in
            CellGroupReading(
                id: idx,
                groupName: "C\(String(format: "%02d", idx))",
                voltage: 3.870 + Double.random(in: 0.005...0.018),
                temperature: 28.5 + Double.random(in: 0.2...1.8),
                isBalancing: idx % 3 == 0
            )
        }
    }
}

// MARK: - Power Delivery & Diagnostic Metrics
public struct PowerDeliveryMetric: Identifiable {
    public let id = UUID()
    public let timestamp: String
    public let powerKw: Double
    public let regenKw: Double
    public let thermalLoadPercent: Double
}

public struct DiagnosticAlert: Identifiable {
    public let id = UUID()
    public let title: String
    public let detail: String
    public let level: AlertLevel
    public let timestamp: String
    
    public enum AlertLevel {
        case normal
        case advisory
        case warning
    }
}
