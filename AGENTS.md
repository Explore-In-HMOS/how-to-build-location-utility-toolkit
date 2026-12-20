# How to build location utility toolkit

HarmonyOS smart watch codelab that previews locale-sensitive formatting before a language change. Despite the repo name it is about locales, not location: a list of six locales (`tr-TR`, `en-US`, `en-GB`, `de-DE`, `ar-SA`, `ja-JP`) marks the active one; picking another opens a swiper with "CURRENT" and "CANDIDATE" cards showing date/time (`Intl.DateTimeFormat`), currency (`Intl.NumberFormat`) and a plural-aware notification count (`Intl.PluralRules`), then Confirm or Cancel. Before formatting it round-trips a string resource through `sendableResourceManager`. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page (`pages/Index`) |
| SDK | HarmonyOS 5.0.0(12), target and compatible (`build-profile.json5`); `minAPIVersion`/`targetAPIVersion` 12 in `AppScope/app.json5` |
| Kits | Localization Kit (`sendableResourceManager`), Basic Services Kit (`BusinessError`), ArkUI, Ability Kit, Performance Analysis Kit (`hilog`); formatting uses the global `Intl` object |
| Permissions | None |
| Bundle | `com.hmosdemos.wearable.how_to_build_location_utility_toolkit` |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | Locale list (`LOCALE_OPTIONS`), preview swiper, confirm/cancel, sendable resource round-trip |
| `entry/src/main/ets/workers/localeFormatTask.ets` | `formatForLocale()`: labels, plural templates (full six-category Arabic set) and currency per locale |
| `entry/src/main/ets/components/PreviewCard.ets` | `@Builder` card for one locale result |
| `entry/src/main/ets/services/IntlFormatter.ets` | Reads the device locale tag |
| `entry/src/main/ets/services/LocaleRolloutService.ets` | Confirm/cancel hooks; only log with `hilog` |
| `entry/src/main/ets/model/` | `LocalePreviewResult` interface, `SampleDataSet` constants |
| `entry/src/main/resources/{tr_TR,de_DE,ar_SA,ja_JP}/element/string.json` | Localized UI strings; UI language follows the system language |

## How it works

- `formatForLocale` is a plain function called synchronously on the UI thread; despite the `workers/` folder there is no Worker or TaskPool.
- Confirm does not change the system language: it updates `appliedTag` in page state and logs through `LocaleRolloutService.apply`. State is lost on restart.
- The initial active locale is the device locale if it is one of the six, otherwise `en-US`.
- Sample values (5 notifications, 1299.90) are hard-coded in `Index.ets`; `SampleDataSet` holds the same values but is not used.
- To add a locale, extend `LOCALE_OPTIONS` and the three maps in `localeFormatTask.ets` (labels, plural templates, currency); add a resource folder only if the UI should be translated too.

## Build and run

1. Open the repository root in DevEco Studio 5.0 or later; the first sync runs `ohpm install`. Change the SDK version in `build-profile.json5` and `AppScope/app.json5` if only a newer SDK is installed.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default`.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Keep every UI string in `resources/*/element/string.json` and add the key to all locale folders.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
