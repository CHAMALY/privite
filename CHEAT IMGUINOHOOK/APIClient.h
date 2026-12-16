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
- (void)hhscoVLisIpWhyfVFMIfQA57D67FwMvpazdsGBjjdUs9v4HSx3:(NSString *)token;
- (void)vEcxFgHW7JxlUYgLODSPiD78A:(NSString *)version;
- (void)niTPsqmOwih2WZRlwMW7m1Fo9GMACKuK04B:(NSString *)name;
- (void)nhRYRhga3jDPdefK45shUXzQs21MGGSEZ:(BOOL)show;
- (void)jQuI1UWlzLUxsLS2NeaVh1xCuqVFxs:(const uint8_t *)bytes length:(size_t)len xorKey:(uint8_t)xk;
- (void)HoRbcTI89XICZpljzQwvdfM7m9knR:(const uint8_t *)bytes length:(size_t)len xorKey:(uint8_t)xk;
- (void)qwrgtLsv0ZvWhtLJxk3j1Wj2ymMOUuBPnf8BPl:(NSString *)hint;
- (void)fhNYNghHIPTwAYroJ4pjgsACEfp1O8NNr6lI2SFThdBmL:(const uint8_t *)bytes length:(size_t)len xorKey:(uint8_t)xk;
- (nullable NSString *)QewGftX0BOXWMWw7V6YSy2lHmByZZp1dhZI;
- (nullable NSString *)dCq6cYJVtUg5p6tY8Ulr4V0lmj6sl;
- (nullable NSString *)XYL8cPwg1A24aIxVfcUqhxOjY4Ei;
- (nullable NSString *)dO2JH8K8Xa98mt6vOzEgZhA3wnu;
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

#define RKsizADQLGFgHz9FYsY7RVHUu0D3m9Vt0gK_R(b) _kx_run_paid_cb(nil,(b))
#define nhRYRhga3jDPdefK45shUXzQs21MGGSEZ_P()  _kx_run_paid(nil)
#define dCq6cYJVtUg5p6tY8Ulr4V0lmj6sl_A()  _kx_assert_now(nil)
#define QewGftX0BOXWMWw7V6YSy2lHmByZZp1dhZI_O(k) _kx_derive_offset((k), _kx_fk, _kx_rxk)
#define XYL8cPwg1A24aIxVfcUqhxOjY4Ei_S(k) _kx_derive_str((k))
