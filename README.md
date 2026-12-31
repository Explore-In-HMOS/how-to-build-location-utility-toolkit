> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-build-location-utility-toolkit/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How to build location utility toolkit

The `How to build location utility toolkit` codelab demonstrates how to preview language and region-sensitive formatting on a HarmonyOS smart wearable before committing a locale change. It combines `@ohos.intl` formatting rules with `@kit.LocalizationKit`'s `sendableResourceManager` to keep all locale-check behaviors together in a single believable wearable workflow on a small round screen.

# Preview
<div>
<img src="screenshots/loc1.png" width="24%"/>
<img src="screenshots/loc3.png" width="24%"/>
<img src="screenshots/loc4.png" width="24%"/>
</div>

# Use Cases

* **Language list with active indicator:** Six language/region entries are displayed in a scrollable list. The currently applied locale is marked with a `✓`. The list itself is localised — its header and action labels are resolved from locale-qualified resource folders (`tr_TR/`, `de_DE/`, `ar_SA/`, `ja_JP/`) so the UI language follows the device system language automatically.
* **Date and time formatting:** `Intl.DateTimeFormat` formats the current timestamp under each locale's rules (day/month order, 12 h vs 24 h, script).
* **Currency formatting:** `Intl.NumberFormat` with `style: 'currency'` applies the locale's own currency and number grouping. Each locale ships with its natural currency: ₺ for `tr-TR`, $ for `en-US`, £ for `en-GB`, € for `de-DE`, ﷼ for `ar-SA`, ¥ for `ja-JP`.
* **Plural-aware notification text:** `Intl.PluralRules` selects the grammatically correct plural category (one / other / few / many / zero / two) for the notification count. All six locales carry their own templates, including the full six-category Arabic ruleset.
* **`sendableResourceManager` round-trip:** Before formatting, the app converts a `Resource` reference to a `SendableResource` via `sendableResourceManager.resourceToSendableResource`, then converts it back with `sendableResourceToResource` and logs the resolved resource ID — demonstrating the documented cross-boundary resource handoff from `@kit.LocalizationKit`.
* **Confirm / cancel flow:** Confirming a candidate makes it the new active locale and returns to the list with the `✓` updated. Cancelling discards the preview with no state change.

# Tech Stack

* **Language:** ArkTS / ArkUI
* **Framework:** HarmonyOS SDK 5.0.0 (API 12)
* **Tools:** DevEco Studio 6.0.1
* **Libraries:**
  * `@kit.ArkUI`
  * `@kit.AbilityKit`
  * `@kit.LocalizationKit` (`sendableResourceManager`)
  * `@ohos.intl` (locale validation via `intl.Locale`)
  * `@kit.BasicServicesKit`

# Directory Structure

```
entry/src/main/
|---ets/
|   |---entryability/
|   |   |---EntryAbility.ets
|   |---components/
|   |   |---PreviewCard.ets          
|   |   |---LocalePreviewResult.ets  
|   |---pages/
|   |   |---Index.ets 
|   |   |---IntlFormatter.ets        
|   |   |---LocaleRolloutService.ets 
|   |---workers/
|       |---localeFormatTask.ets   
|---resources/
|   |---base/
|   |   |---element/
|   |   |   |---color.json
|   |   |   |---string.json
|   |   |---media/                   
|   |   |---profile/
|   |           |---main_pages.json
|   |---tr_TR/element/string.json    
|   |---de_DE/element/string.json    
|   |---ar_SA/element/string.json    
|   |---ja_JP/element/string.json    
|---module.json5
```

# Constraints and Restrictions

### Supported Devices

* Huawei Watch 5

### Work Conditions

* `targetSdkVersion` and `compatibleSdkVersion` in `build-profile.json5`, and `minAPIVersion` / `targetAPIVersion` in `AppScope/app.json5`, are set to `5.0.0(12)`. Update these values to match the SDK installed in your DevEco Studio (`Project Structure > Project > Compile SDK`) before building.
* Signing must be configured via `Project Structure > Signing Configs > Automatically generate signature` (requires a Huawei ID).

# License

**How to build location utility toolkit** is distributed under the terms of the **MIT License**.  
See the [LICENSE](LICENSE) for more information.
