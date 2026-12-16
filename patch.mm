// PATCHEDV2.mm - FIXED VERSION
#define PATCH_MODE
#import <Foundation/Foundation.h>

// Only need declarations from va.h here to avoid duplicate symbol definitions.
// The full definitions are compiled in another translation unit (e.g. FluckDrawView.mm).
#define VA_DECLARATIONS_ONLY
#import "va.h"
#undef VA_DECLARATIONS_ONLY

static void LogToFile(NSString* msg) {
    NSString* dir = [NSHomeDirectory() stringByAppendingPathComponent:@"Documents/HACKVIPIOS"];
    [NSFileManager.defaultManager createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil];
    NSString* path = [dir stringByAppendingPathComponent:@"patch_log.txt"];
    NSDateFormatter* fmt = [[NSDateFormatter alloc] init];
    fmt.dateFormat = @"yyyy-MM-dd HH:mm:ss";
    NSString* line = [NSString stringWithFormat:@"[%@] %@\n", [fmt stringFromDate:[NSDate date]], msg];
    if (![NSFileManager.defaultManager fileExistsAtPath:path]) {
        [line writeToFile:path atomically:NO encoding:NSUTF8StringEncoding error:nil];
    } else {
        NSFileHandle* fh = [NSFileHandle fileHandleForUpdatingAtPath:path];
        if (fh) {
            [fh seekToEndOfFile];
            [fh writeData:[line dataUsingEncoding:NSUTF8StringEncoding]];
            [fh closeFile];
        }
    }
    NSLog(@"%@", msg);
}
#define TARGET_BINARY "freefireth"




// Physics.Raycast is often in UnityFramework on iOS - try "Frameworks/UnityFramework.framework/UnityFramework" if freefireth fails
#define TARGET_FRAMEWORK "Frameworks/UnityFramework.framework/UnityFramework"


#define hook 0x6B49D04          

#define hook1 0x58DD374

//#define hook2 0x5636D1C

/*
#define hook3 0x56CD084


#define hook4 0x561C8A0

#define hook5 0x56CD0F0

#define hook6 0x563A490

#define hook7 0x570ACCC

//#define hook8 0x478114C

//#define hook9 0x383F364

*/





#define RET_OPCODE     "C0035FD6"
#define FALSE_OPCODE   "000080D2"
#define TRUE_OPCODE    "200080D2"
#define NULL_OPCODE    "000080D2"

__attribute__((constructor))
static void CreatePatchedBinary(void) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 2 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
        LogToFile(@"[DEBUG] Starting patching process...");
        LogToFile([NSString stringWithFormat:@"[DEBUG] Bundle path: %@", NSBundle.mainBundle.bundlePath]);

        // Try StaticInlineHookPatch - load, add hook sections, install trampoline, save
        // Empty patch "" = trampoline only (dobby inserts branch, no byte overwrite)
        const char* binaries[] = { TARGET_BINARY, TARGET_FRAMEWORK };

        // All RVAs we want trampolines for
        uint64_t rvAsToPatch[] = {

            hook,
hook1,
//hook2,

/*
hook3,
hook4,
hook5,
hook6,
hook7,
//hook8,
//hook9,
*/
            
            
            
        };

        NSString* lastErr = nil;
        BOOL success = NO;

        for (int i = 0; i < 2; i++) {
            NSString* fullPath = [NSBundle.mainBundle.bundlePath stringByAppendingPathComponent:[NSString stringWithUTF8String:binaries[i]]];
            if (![NSFileManager.defaultManager fileExistsAtPath:fullPath]) {
                LogToFile([NSString stringWithFormat:@"[SKIP] Binary not found: %s", binaries[i]]);
                continue;
            }
            LogToFile([NSString stringWithFormat:@"[INFO] Trying binary: %s", binaries[i]]);
            for (int j = 0; j < (int)(sizeof(rvAsToPatch) / sizeof(rvAsToPatch[0])); j++) {
                uint64_t rva = rvAsToPatch[j];
                LogToFile([NSString stringWithFormat:@"[INFO] Patching RVA 0x%llX in %s", rva, binaries[i]]);
                lastErr = StaticInlineHookPatch((char*)binaries[i], rva, "");
                // Success message contains "HACKVIPIOS" or "Documents"
                if (lastErr && ([lastErr containsString:@"HACKVIPIOS"] || [lastErr containsString:@"Documents"])) {
                    success = YES;
                    LogToFile([NSString stringWithFormat:@"[SUCCESS] Patched RVA 0x%llX: %@", rva, lastErr]);
                } else {
                    LogToFile([NSString stringWithFormat:@"[ERROR] RVA 0x%llX in %s: %@", rva, binaries[i], lastErr ?: @"(no error msg)"]);
                }
            }

            if (success) {
                break;
            }
        }
        if (!success) {
            LogToFile([NSString stringWithFormat:@"[FAIL] Could not create patched binary. Last error: %@", lastErr]);
        }
        LogToFile(@"[INFO] Output folder: ~/Documents/HACKVIPIOS/ - copy patched file to .app and resign");

    });
}