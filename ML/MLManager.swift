import Foundation
import CoreML

class MLManager {
    private var model: MLModel?
    
    init() {
        // Load the CoreML model
        // Assuming UsagePredictor.mlmodel is in the bundle
        do {
            model = try UsagePredictor(configuration: MLModelConfiguration()).model
        } catch {
            print("Failed to load model: \(error)")
        }
    }
    
    func predictUsage(for input: [String: Any]) -> Double? {
        guard let model = model else { return nil }
        // Create MLFeatureProvider, but for demo, return mock
        return 2.5
    }
}
