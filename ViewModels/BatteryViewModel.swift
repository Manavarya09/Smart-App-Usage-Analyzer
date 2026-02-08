import SwiftUI

class BatteryViewModel: ObservableObject {
    @Published var batteryData: [BatteryDataPoint] = []
    @Published var currentLevel: Double = 0.0
    @Published var drainRate: Double = 0.0
    
    init() {
        loadData()
        startMonitoring()
    }
    
    func loadData() {
        // Load historical data from store
        batteryData = MetricsStore.shared.batteryData
        
        // Get current battery level from Objective-C
        let level = Double(BatteryMonitor.shared().currentBatteryLevel())
        currentLevel = level
        
        // Calculate drain rate (mock or from metrics)
        if let metrics = BatteryMonitor.shared().batteryDrainMetrics() as? [String: NSNumber] {
            drainRate = metrics["drainPerHour"]?.doubleValue ?? 0.05
        }
    }
    
    func startMonitoring() {
        // Periodic update
        Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { _ in
            self.loadData()
        }
    }
}
