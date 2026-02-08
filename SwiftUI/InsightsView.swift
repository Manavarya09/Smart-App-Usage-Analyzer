import SwiftUI

struct InsightsView: View {
    @State var insights: [Insight] = InsightEngine.shared.generateInsights()
    
    var body: some View {
        List(insights) { insight in
            InsightCard(insight: insight)
        }
        .navigationTitle("AI Insights")
        .onAppear {
            insights = InsightEngine.shared.generateInsights()
        }
    }
}
