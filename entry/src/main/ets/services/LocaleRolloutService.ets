import { hilog } from '@kit.PerformanceAnalysisKit';

const DOMAIN = 0x0001;

export class LocaleRolloutService {
  static apply(targetLocaleTag: string): void {
    hilog.info(DOMAIN, 'LocaleRollout', 'Locale confirmed and applying: %{public}s', targetLocaleTag);
  }

  static cancel(): void {
    hilog.info(DOMAIN, 'LocaleRollout', '%{public}s', 'Locale preview cancelled.');
  }
}
