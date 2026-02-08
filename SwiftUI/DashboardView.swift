import SwiftUI
import Charts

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

struct BatteryDrainChart: View {
    let data: [BatteryDataPoint]
    
    var body: some View {
        VStack {
            Text("Battery Drain (Hourly)")
                .font(.headline)
            Chart(data) { point in
                LineMark(
                    x: .value("Time", point.time),
                    y: .value("Drain %", point.drain * 100)
                )
            }
            .frame(height: 200)
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(10)
    }
}

struct AppUsageChart: View {
    let data: [UsageDataPoint]
    
    var body: some View {
        VStack {
            Text("App Category Usage (Hours)")
                .font(.headline)
            Chart(data) { point in
                BarMark(
                    x: .value("Category", point.category),
                    y: .value("Usage", point.usage)
                )
            }
            .frame(height: 200)
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(10)
    }
}

struct InsightCard: View {
    let insight: Insight
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(insight.title)
                .font(.headline)
            Text(insight.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.blue.opacity(0.1))
        .cornerRadius(10)
    }
}
