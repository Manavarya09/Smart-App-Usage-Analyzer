#import "PerformanceSampler.h"

@implementation PerformanceSampler

- (NSDictionary *)performanceMetrics {
    // Sample performance metrics
    // In real app, use sysctl or other APIs
    return @{@"cpuUsage": @0.3, @"memoryUsage": @0.5, @"networkUsage": @0.1};
}

@end
