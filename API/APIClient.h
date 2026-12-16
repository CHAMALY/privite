//
//  APIClient.h - Kyojinx License SDK
//  Generated for: rioss_rioss.api
//  DO NOT SHARE - method names are unique to your build
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface APIClient : NSObject
+ (instancetype)sharedAPIClient;
- (void)p20SD29fIa67dwmOsybng4f2bIxCXv9c53mEnVdVVV2IzpEbM7:(NSString *)token;
- (void)rP62dxM4aqXFb9iFfB8iQMGyK9ZV:(NSString *)version;
- (void)wQJZkILs9eV44Aw3wbbW5XhmerPvBjBsTuEFLVT:(NSString *)name;
- (void)xlAat2XNfU0ViR27Habgt5eMZYYlRyfJc4HYR:(BOOL)show;
- (void)vVaxF3lHs3CSfORlhNuTVHOzCLWZbNsrhgUVDP4of8:(const uint8_t *)bytes length:(size_t)len xorKey:(uint8_t)xk;
- (void)GxYz6gdtAHFGBcbtdyuVatJpwBnx6FDBZLpQU7Sfvfpr:(const uint8_t *)bytes length:(size_t)len xorKey:(uint8_t)xk;
- (void)uPcNYNAPWxDPdtEwYk5ovPNKJwiyG2EXVXSzztLMAs:(NSString *)hint;
- (void)OYbiS2T15w72bkCku9s9b1ULGaAlf9b:(const uint8_t *)bytes length:(size_t)len xorKey:(uint8_t)xk;
- (nullable NSString *)uQFFfXok6BdYHK3WFlXXUU83l50DmPv7udsTdAdGHuw3LACyV;
- (nullable NSString *)CT5k2mssGyufQ87wSn34znLqjUptLDwvWct;
- (nullable NSString *)sOeoK4P9e4qkpYC57d03SeXfLCXbSJ2VP6zqDDBRsq0;
- (nullable NSString *)VZYhTVsC8gPB16piGQuVcOcvXwVtnOF3aB1fCZjrR;
@end

NS_ASSUME_NONNULL_END

#ifdef __cplusplus
extern "C" {
#endif
void     _kx_run_paid_cb(APIClient * _Nullable api, void(^ _Nullable cb)(void));
void     _kx_run_paid(APIClient * _Nullable api);
void     _kx_assert_now(APIClient * _Nullable api);
uint64_t _kx_derive_offset(const char * _Nonnull key, const uint8_t * _Nonnull fk, uint8_t rxk);
const char * _Nullable _kx_derive_str(const char * _Nonnull key);
extern uint8_t _kx_fk[32];
extern uint8_t _kx_rxk;
#ifdef __cplusplus
}
#endif

#define B2gc7RM8iAqSk3Kx6R8Igu0mJoqQN3M_R(b) _kx_run_paid_cb(nil,(b))
#define xlAat2XNfU0ViR27Habgt5eMZYYlRyfJc4HYR_P()  _kx_run_paid(nil)
#define CT5k2mssGyufQ87wSn34znLqjUptLDwvWct_A()  _kx_assert_now(nil)
#define uQFFfXok6BdYHK3WFlXXUU83l50DmPv7udsTdAdGHuw3LACyV_O(k) _kx_derive_offset((k), _kx_fk, _kx_rxk)
#define sOeoK4P9e4qkpYC57d03SeXfLCXbSJ2VP6zqDDBRsq0_S(k) _kx_derive_str((k))
