import SwiftUI

class DashboardViewModel: ObservableObject {
    @Published var batteryData: [BatteryDataPoint] = []
    @Published var usageData: [UsageDataPoint] = []
    @Published var insights: [Insight] = []
    
    init() {
        loadMockData()
        insights = InsightEngine.shared.generateInsights()
    }
    
    func loadMockData() {
        // Mock data for demo mode
        batteryData = [
            BatteryDataPoint(time: Date().addingTimeInterval(-3600*3), drain: 0.05),
            BatteryDataPoint(time: Date().addingTimeInterval(-3600*2), drain: 0.08),
            BatteryDataPoint(time: Date().addingTimeInterval(-3600), drain: 0.12),
        ]
        usageData = [
            UsageDataPoint(category: "Social", usage: 2.5),
            UsageDataPoint(category: "Productivity", usage: 1.0),
            UsageDataPoint(category: "Entertainment", usage: 3.0),
        ]
    }
}
