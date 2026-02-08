import SwiftUI

@main
struct InsightOSApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            TabView {
                DashboardView()
                    .tabItem {
                        Label("Dashboard", systemImage: "house")
                    }
                BatteryView()
                    .tabItem {
                        Label("Battery", systemImage: "battery.100")
                    }
                UsageView()
                    .tabItem {
                        Label("Usage", systemImage: "chart.bar")
                    }
                InsightsView()
                    .tabItem {
                        Label("Insights", systemImage: "lightbulb")
                    }
            }
        }
    }
}

struct DashboardView: View {
    @StateObject var viewModel = DashboardViewModel()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("InsightOS Dashboard")
                    .font(.largeTitle)
                    .padding()
                
                // Battery Drain Chart
                BatteryDrainChart(data: viewModel.batteryData)
                
                // App Usage Chart
                AppUsageChart(data: viewModel.usageData)
                
                // Insights
                ForEach(viewModel.insights) { insight in
                    InsightCard(insight: insight)
                }
            }
            .padding()
        }
    }
}
