import SwiftUI
import Charts

struct UsageView: View {
    @State var usageData: [UsageDataPoint] = [
        UsageDataPoint(category: "Social", usage: 2.5),
        UsageDataPoint(category: "Productivity", usage: 1.0),
        UsageDataPoint(category: "Entertainment", usage: 3.0),
        UsageDataPoint(category: "Utilities", usage: 0.5),
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("App Usage Analysis")
                    .font(.largeTitle)
                    .padding()
                
                // Usage Chart
                AppUsageChart(data: usageData)
                
                // Peak Usage
                VStack {
                    Text("Peak Usage Window")
                        .font(.headline)
                    Text("10 AM - 12 PM")
                        .font(.title2)
                }
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(10)
                
                // Category Breakdown
                VStack(alignment: .leading) {
                    Text("Category Breakdown")
                        .font(.headline)
                    ForEach(usageData) { data in
                        HStack {
                            Text(data.category)
                            Spacer()
                            Text("\(String(format: "%.1f", data.usage)) hours")
                        }
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
            }
            .padding()
        }
        .navigationTitle("Usage")
    }
}
