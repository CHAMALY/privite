# Kyojinx License SDK - Integration Guide
Generated for: rioss_rioss.api

---

## Step 1 - Add files

    YourTweak/
      API/
        libKyojinxSDK.a
        APIClient.h

## Step 2 - Makefile

    YourTweakName_LDFLAGS    += -L$(THEOS_PROJECT_DIR)/API -lKyojinxSDK
    YourTweakName_FRAMEWORKS += UIKit Foundation Security SystemConfiguration

---

## Step 3 - Initialize

    static void didFinishLaunching(CFNotificationCenterRef c, void *o,
        CFStringRef n, const void *obj, CFDictionaryRef i)
    {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)),
            dispatch_get_main_queue(), ^{
            APIClient *API = [APIClient sharedAPIClient];
            [API p20SD29fIa67dwmOsybng4f2bIxCXv9c53mEnVdVVV2IzpEbM7:@ENCRYPT("YOUR_TOKEN_HERE")];
            [API rP62dxM4aqXFb9iFfB8iQMGyK9ZV:@ENCRYPT("1.0.0")];
            [API wQJZkILs9eV44Aw3wbbW5XhmerPvBjBsTuEFLVT:@ENCRYPT("YOUR PACKAGE NAME")];

            B2gc7RM8iAqSk3Kx6R8Igu0mJoqQN3M_R(^{
                dispatch_async(dispatch_get_main_queue(), ^{
                    extraInfo = [MenuLoad new];
                    [extraInfo initTapGes];
                });
            });
        });
    }

    __attribute__((constructor)) static void initialize() {
        CFNotificationCenterAddObserver(
            CFNotificationCenterGetLocalCenter(), NULL, &didFinishLaunching,
            (CFStringRef)UIApplicationDidFinishLaunchingNotification,
            NULL, CFNotificationSuspensionBehaviorDrop);
    }

---

## Step 4 - REQUIRED: Assert in every critical method

Add CT5k2mssGyufQ87wSn34znLqjUptLDwvWct_A() as the FIRST LINE of initTapGes, showMenu,
buttonDragged, and every method that touches features or menu.

    -(void)initTapGes {
        CT5k2mssGyufQ87wSn34znLqjUptLDwvWct_A();
        // rest of your code
    }

    -(void)showMenu:(UITapGestureRecognizer *)tap {
        CT5k2mssGyufQ87wSn34znLqjUptLDwvWct_A();
        if (tap.state == UIGestureRecognizerStateEnded)
            [ImGuiDrawView showChange:![ImGuiDrawView isMenuShowing]];
    }

---

## Step 5 - Using offsets from dashboard

Set your offset values in Admin -> Packages -> Payload.
Enter values as DECIMAL integers (convert hex first).
Example: 0x28FC854 
### Correct way to read and use an offset:

    // Declare as uintptr_t — required for pointer/hook usage
    uintptr_t myHook = (uintptr_t)uQFFfXok6BdYHK3WFlXXUU83l50DmPv7udsTdAdGHuw3LACyV_O("myKey");
    if (!myHook) return; // always guard — returns 0 if session invalid

    // Use directly with getRealOffset or any hook function
    this->GetHp = (int (*)(void *))getRealOffset(myHook);

### Reading multiple offsets at once:

    uintptr_t hp    = (uintptr_t)uQFFfXok6BdYHK3WFlXXUU83l50DmPv7udsTdAdGHuw3LACyV_O("gethp");
    uintptr_t local = (uintptr_t)uQFFfXok6BdYHK3WFlXXUU83l50DmPv7udsTdAdGHuw3LACyV_O("getlocal");
    if (!hp || !local) return; // guard all at once

    this->GetHp    = (int (*)(void *))getRealOffset(hp);
    this->GetLocal = (int (*)(void *))getRealOffset(local);

### Display offset value for debugging:

    uintptr_t hp = (uintptr_t)uQFFfXok6BdYHK3WFlXXUU83l50DmPv7udsTdAdGHuw3LACyV_O("gethp");
    NSLog(@"hp offset: 0x%llX", (uint64_t)hp);

### Using a string from dashboard:

    const char *val = sOeoK4P9e4qkpYC57d03SeXfLCXbSJ2VP6zqDDBRsq0_S("myKey");
    if (!val) return;
    // use val as needed

---

## Your unique tokens

    B2gc7RM8iAqSk3Kx6R8Igu0mJoqQN3M_R(^{ ... })   validation + callback
    xlAat2XNfU0ViR27Habgt5eMZYYlRyfJc4HYR_P()            validation no callback
    CT5k2mssGyufQ87wSn34znLqjUptLDwvWct_A()            state check - first line of every critical method
    uQFFfXok6BdYHK3WFlXXUU83l50DmPv7udsTdAdGHuw3LACyV_O("key")     read offset as uint64_t - cast to uintptr_t before use
    sOeoK4P9e4qkpYC57d03SeXfLCXbSJ2VP6zqDDBRsq0_S("key")     read string

Do NOT share APIClient.h or libKyojinxSDK.a.
These tokens are unique to rioss_rioss.api.
