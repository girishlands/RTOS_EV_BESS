import Foundation
import CoreLocation

// MARK: - Charging Station Model (Hyderabad, India Focus)
public struct ChargingStation: Identifiable {
    public let id: UUID
    public let name: String
    public let areaName: String
    public let coordinate: CLLocationCoordinate2D
    public let powerKw: Int
    public let connectorType: String
    public let availableBays: Int
    public let totalBays: Int
    public let distanceKm: Double
    public let tariffPerKwh: String
    public let isOpen24Hours: Bool
    
    public init(
        id: UUID = UUID(),
        name: String,
        areaName: String,
        latitude: Double,
        longitude: Double,
        powerKw: Int,
        connectorType: String,
        availableBays: Int,
        totalBays: Int,
        distanceKm: Double,
        tariffPerKwh: String = "₹18.50/kWh",
        isOpen24Hours: Bool = true
    ) {
        self.id = id
        self.name = name
        self.areaName = areaName
        self.coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        self.powerKw = powerKw
        self.connectorType = connectorType
        self.availableBays = availableBays
        self.totalBays = totalBays
        self.distanceKm = distanceKm
        self.tariffPerKwh = tariffPerKwh
        self.isOpen24Hours = isOpen24Hours
    }
    
    public var isAvailable: Bool {
        availableBays > 0
    }
    
    public var availabilityText: String {
        "\(availableBays)/\(totalBays) Available"
    }
}

// MARK: - Hyderabad Charging Station Dataset
public extension ChargingStation {
    static let hyderabadStations: [ChargingStation] = [
        ChargingStation(
            name: "Gachibowli Fast Hub",
            areaName: "Near Financial District, Gachibowli",
            latitude: 17.4401,
            longitude: 78.3489,
            powerKw: 60,
            connectorType: "CCS2 / Type 2",
            availableBays: 4,
            totalBays: 6,
            distanceKm: 3.2,
            tariffPerKwh: "₹19.00/kWh"
        ),
        ChargingStation(
            name: "Jubilee Hills Fast Charger",
            areaName: "Road No. 36, Jubilee Hills",
            latitude: 17.4319,
            longitude: 78.4073,
            powerKw: 120,
            connectorType: "CCS2 Dual Gun",
            availableBays: 2,
            totalBays: 4,
            distanceKm: 5.1,
            tariffPerKwh: "₹21.50/kWh"
        ),
        ChargingStation(
            name: "Hitec City Station",
            areaName: "Cyber Towers Gateway, Madhapur",
            latitude: 17.4504,
            longitude: 78.3808,
            powerKw: 30,
            connectorType: "CCS2 Fast",
            availableBays: 3,
            totalBays: 3,
            distanceKm: 2.4,
            tariffPerKwh: "₹18.00/kWh"
        ),
        ChargingStation(
            name: "Banjara Hills Smart EV Hub",
            areaName: "Road No. 12, Banjara Hills",
            latitude: 17.4156,
            longitude: 78.4350,
            powerKw: 50,
            connectorType: "CCS2 Ultra",
            availableBays: 1,
            totalBays: 2,
            distanceKm: 7.8,
            tariffPerKwh: "₹19.50/kWh"
        ),
        ChargingStation(
            name: "Inorbit Mega Charger",
            areaName: "Mindspace Road, Madhapur",
            latitude: 17.4348,
            longitude: 78.3868,
            powerKw: 60,
            connectorType: "CCS2 / GB/T",
            availableBays: 5,
            totalBays: 6,
            distanceKm: 4.0,
            tariffPerKwh: "₹18.50/kWh"
        )
    ]
}
