// import 'dart:ui';
//
// import 'package:get/get.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
//
// class AdController extends GetxController {
//   InterstitialAd? interstitialAd;
//   int adLoadAttempts = 0;
//
//   @override
//   void onInit() {
//     super.onInit();
//     loadInterstitialAd();
//   }
//
//   void loadInterstitialAd() {
//     InterstitialAd.load(
//       adUnitId: 'ca-app-pub-3940256099942544/1033173712', // ✅ Test ID
//       request: const AdRequest(),
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (ad) {
//           interstitialAd = ad;
//           adLoadAttempts = 0;
//         },
//         onAdFailedToLoad: (error) {
//           adLoadAttempts++;
//           interstitialAd = null;
//           if (adLoadAttempts <= 2) {
//             loadInterstitialAd();
//           }
//         },
//       ),
//     );
//   }
//
//   void showInterstitialAd(VoidCallback onAdClosed) {
//     if (interstitialAd != null) {
//       interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           ad.dispose();
//           loadInterstitialAd();
//           onAdClosed(); // 👉 After ad closes
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) {
//           ad.dispose();
//           loadInterstitialAd();
//           onAdClosed(); // 👉 Proceed even if ad fails
//         },
//       );
//       interstitialAd!.show();
//     } else {
//       onAdClosed(); // 👉 Proceed if ad not loaded
//     }
//   }
//
//   void handleConvertClick(VoidCallback onAdClosed) {
//     if (interstitialAd != null) {
//       interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           ad.dispose();
//           loadInterstitialAd(); // preload next ad
//           onAdClosed(); // execute what you wanted to do
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) {
//           ad.dispose();
//           loadInterstitialAd(); // retry
//           onAdClosed(); // continue anyway
//         },
//       );
//       interstitialAd!.show();
//     } else {
//       onAdClosed(); // proceed without ad if not ready
//     }
//   }
//
//
//
//   void showGenerateAdIfReady({VoidCallback? onAdClosed}) {
//     if (interstitialAd != null) {
//       interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           ad.dispose();
//           loadInterstitialAd(); // Preload next ad
//           if (onAdClosed != null) onAdClosed();
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) {
//           ad.dispose();
//           loadInterstitialAd(); // Retry load
//           if (onAdClosed != null) onAdClosed();
//         },
//       );
//       interstitialAd!.show();
//       interstitialAd = null; // Prevent reusing old ad
//     } else {
//       print("🔁 Interstitial ad not ready");
//       if (onAdClosed != null) onAdClosed();
//     }
//   }
//
//
// }
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdController extends GetxController {
  BannerAd? bannerAd;
  InterstitialAd? interstitialAd;
  RewardedAd? rewardedAd;
  NativeAd? nativeAd;
  int convertClickCount = 0;
  int generateClickCount = 0;

  var isBannerAdLoaded = false.obs;
  var isNativeAdLoaded = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadBannerAd();
    loadInterstitialAd();
    loadRewardedAd();
    loadNativeAd();
  }

  @override
  void onClose() {
    nativeAd?.dispose();
    super.onClose();
  }

  void loadBannerAd() {
    bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-3940256099942544/6300978111', // Test Banner
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => isBannerAdLoaded.value = true,
        onAdFailedToLoad: (_, __) => isBannerAdLoaded.value = false,
      ),
    )..load();
  }

  void loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712', // Test Interstitial
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => interstitialAd = ad,
        onAdFailedToLoad: (error) => interstitialAd = null,
      ),
    );
  }

  void showInterstitialAd() {
    if (interstitialAd != null) {
      interstitialAd!.show();
      loadInterstitialAd(); // Load again after showing
    }
  }

  void loadRewardedAd() {
    RewardedAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/5224354917', // Test Rewarded
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) => rewardedAd = ad,
        onAdFailedToLoad: (error) => rewardedAd = null,
      ),
    );
  }

  void showRewardedAd() {
    if (rewardedAd != null) {
      rewardedAd!.show(
        onUserEarnedReward: (ad, reward) {
          Get.snackbar("Reward Earned", "${reward.amount} ${reward.type}");
        },
      );
      loadRewardedAd();
    }
  }


  void loadNativeAd() {
    nativeAd = NativeAd(
      adUnitId: 'ca-app-pub-3940256099942544/2247696110', // ✅ Test ID
      factoryId: 'adFactoryExample',                      // ✅ Must match Kotlin file
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          nativeAd = ad as NativeAd;
          isNativeAdLoaded.value = true;
          print('✅ Native Ad Loaded');
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          print('❌ Failed to load native ad: $error');
        },
      ),
      request: const AdRequest(),
    );

    nativeAd!.load();
  }


  void handleConvertClick(Future<void> Function() action) {
    convertClickCount++;
    if (convertClickCount >= 3 && interstitialAd != null) {
      interstitialAd!.show();
      convertClickCount = 0;
      loadInterstitialAd(); // Reload after showing
    } else {
      action(); // Run actual logic if not showing ad
    }
  }

  void handleGenerateClick(Future<void> Function() action) {
    generateClickCount++;
    if (generateClickCount >= 3 && interstitialAd != null) {
      interstitialAd!.show();
      generateClickCount = 0;
      loadInterstitialAd();
    } else {
      action();
    }
  }

}
