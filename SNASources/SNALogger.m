//
//  SNALogger.m
//  
//
//  Created by Alejandro Orozco Builes on 11/01/24.
//

#import <Foundation/Foundation.h>
#import "SNALogger.h"

@implementation SNALogger

// Array to store log entries during a session
static NSMutableArray<NSString *> *logs;

+ (void)initialize {
    if (self == [SNALogger class]) {
        logs = [NSMutableArray array];
    }
}

// Start a new session by clearing existing logs
+ (void)startNewSession {
    @synchronized (self) {
        [logs removeAllObjects];
    }
}

// Record a log entry with time, line, and message
+ (void)log:(NSString *)message lineNumber:(NSInteger)lineNumber {
    NSString *logEntry = [NSString stringWithFormat:@"%@ [Line %ld]: %@", [NSDate date], (long)lineNumber, message];
    @synchronized (self) {
        [logs addObject:logEntry];
    }
}

// Get all logs as a single string
+ (NSString *)getText {
    @synchronized (self) {
        return [logs componentsJoinedByString:@"\n"];
    }
}

@end
