#import <Foundation/Foundation.h>

@interface BatteryMonitor : NSObject

@property (nonatomic, readonly) float currentBatteryLevel;

- (void)startMonitoring;

- (NSDictionary *)batteryDrainMetrics;

+ (instancetype)shared;

@end
