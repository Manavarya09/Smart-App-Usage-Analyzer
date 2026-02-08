import Foundation

struct BatteryDataPoint: Identifiable {
    let id = UUID()
    let time: Date
    let drain: Double
}

struct UsageDataPoint: Identifiable {
    let id = UUID()
    let category: String
    let usage: Double
}

struct Insight: Identifiable {
    let id = UUID()
    let title: String
    let description: String
}

class MetricsStore {
    static let shared = MetricsStore()
    
    var batteryData: [BatteryDataPoint] = []
    var usageData: [UsageDataPoint] = []
    var insights: [Insight] = []
    
    private init() {}
    
    func addBatteryData(_ data: BatteryDataPoint) {
        batteryData.append(data)
    }
    
    func addUsageData(_ data: UsageDataPoint) {
        usageData.append(data)
    }
    
    func addInsight(_ insight: Insight) {
        insights.append(insight)
    }
}
