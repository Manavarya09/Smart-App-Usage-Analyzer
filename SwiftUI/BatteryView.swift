import SwiftUI
import Charts

struct BatteryView: View {
    @StateObject var viewModel = BatteryViewModel()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("Battery Analysis")
                    .font(.largeTitle)
                    .padding()
                
                // Current Battery Level
                VStack {
                    Text("Current Battery Level")
                        .font(.headline)
                    ZStack {
                        Circle()
                            .stroke(Color.gray.opacity(0.2), lineWidth: 20)
                        Circle()
                            .trim(from: 0, to: CGFloat(viewModel.currentLevel))
                            .stroke(Color.green, lineWidth: 20)
                            .rotationEffect(.degrees(-90))
                        Text("\(Int(viewModel.currentLevel * 100))%")
                            .font(.title)
                    }
                    .frame(width: 150, height: 150)
                }
                .padding()
                
                // Drain Rate
                VStack {
                    Text("Estimated Drain Rate")
                        .font(.headline)
                    Text("\(String(format: "%.1f", viewModel.drainRate * 100))% per hour")
                        .font(.title2)
                        .foregroundColor(.red)
                }
                .padding()
                .background(Color.red.opacity(0.1))
                .cornerRadius(10)
                
                // Historical Chart
                BatteryDrainChart(data: viewModel.batteryData)
                
                // Insights
                VStack(alignment: .leading) {
                    Text("Battery Insights")
                        .font(.headline)
                    if viewModel.drainRate > 0.1 {
                        Text("High drain detected. Consider optimizing background apps.")
                            .foregroundColor(.orange)
                    } else {
                        Text("Battery usage is normal.")
                            .foregroundColor(.green)
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
            }
            .padding()
        }
        .navigationTitle("Battery")
    }
}
