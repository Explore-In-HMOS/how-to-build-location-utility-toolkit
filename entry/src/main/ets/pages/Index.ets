import { sendableResourceManager } from '@kit.LocalizationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { formatForLocale } from '../workers/localeFormatTask';
import { LocalePreviewResult } from '../model/LocalePreviewResult';
import { IntlFormatter } from '../services/IntlFormatter';
import { LocaleRolloutService } from '../services/LocaleRolloutService';
import { PreviewCard } from '../components/PreviewCard';

interface LocaleOption {
  tag: string;
  displayName: string;
}


const LOCALE_OPTIONS: LocaleOption[] = [
  { tag: 'tr-TR', displayName: 'Türkçe' },
  { tag: 'en-US', displayName: 'English (US)' },
  { tag: 'en-GB', displayName: 'English (UK)' },
  { tag: 'de-DE', displayName: 'Deutsch' },
  { tag: 'ar-SA', displayName: 'العربية' },
  { tag: 'ja-JP', displayName: '日本語' }
];

@Entry
@Component
struct Index {
  @State appliedTag: string = 'en-US';
  @State selectedTag: string | null = null;
  @State viewMode: string = 'list';
  @State appliedPreview: LocalePreviewResult | null = null;
  @State candidatePreview: LocalePreviewResult | null = null;
  @State isLoading: boolean = false;

  aboutToAppear(): void {
    const deviceTag = IntlFormatter.getCurrentLocaleTag();
    const match = LOCALE_OPTIONS.find((option: LocaleOption) => option.tag === deviceTag);
    this.appliedTag = match !== undefined ? deviceTag : 'en-US';
  }

  selectLocale(tag: string): void {
    this.selectedTag = tag;
    this.viewMode = 'preview';
    this.loadPreview(this.appliedTag, tag);
  }

  confirmSelection(): void {
    if (this.selectedTag !== null) {
      LocaleRolloutService.apply(this.selectedTag);
      this.appliedTag = this.selectedTag;
    }
    this.selectedTag = null;
    this.viewMode = 'list';
    this.getUIContext().getPromptAction().showToast({ message: $r('app.string.toast_applied') });
  }

  cancelSelection(): void {
    LocaleRolloutService.cancel();
    this.selectedTag = null;
    this.viewMode = 'list';
  }

  loadPreview(appliedTag: string, candidateTag: string): void {
    this.isLoading = true;
    this.appliedPreview = null;
    this.candidatePreview = null;

    try {
      const notifSendable = sendableResourceManager.resourceToSendableResource($r('app.string.label_notif'));
      const notifResourceBack = sendableResourceManager.sendableResourceToResource(notifSendable);
      console.info(`Sendable resource round-trip resolved id ${notifResourceBack.id}`);
    } catch (error) {
      const code = (error as BusinessError).code;
      const message = (error as BusinessError).message;
      console.error(`resourceToSendableResource failed, error code: ${code}, message: ${message}.`);
    }

    try {
      this.appliedPreview = formatForLocale(appliedTag, 5, 1299.90);
      this.candidatePreview = formatForLocale(candidateTag, 5, 1299.90);
      this.isLoading = false;
    } catch (err) {
      this.isLoading = false;
      this.getUIContext().getPromptAction().showToast({ message: $r('app.string.toast_error') });
      console.error(`formatForLocale error: ${err}`);
    }
  }

  build() {
    Column() {
      if (this.viewMode === 'list') {
        Column({ space: 6 }) {
          Text($r('app.string.page_header'))
            .fontSize(11)
            .fontWeight(FontWeight.Bold)
            .letterSpacing(1)
            .fontColor($r('app.color.font_secondary'))

          List({ space: 3 }) {
            ForEach(LOCALE_OPTIONS, (option: LocaleOption) => {
              ListItem() {
                Row() {
                  Text(option.displayName)
                    .fontSize(11)
                    .fontColor($r('app.color.font_primary'))
                    .layoutWeight(1)
                  if (option.tag === this.appliedTag) {
                    Text('✓')
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .fontColor($r('app.color.font_accent'))
                  }
                } // add comment
                .width('100%')
                .padding(6)
                .borderRadius(8)
                .backgroundColor($r('app.color.list_item_bg'))
              }
              .onClick(() => {
                this.selectLocale(option.tag);
              })
            }, (option: LocaleOption) => option.tag)
          }
          .width('78%')
          .height('62%')
        }
        .width('100%')
        .height('100%')
        .padding({ top: 14, bottom: 14 })
        .justifyContent(FlexAlign.Center)
      } else {
        Column({ space: 6 }) {
          Swiper() {
            PreviewCard('CURRENT', $r('app.color.font_secondary'), this.appliedPreview)
            PreviewCard('CANDIDATE', $r('app.color.font_accent'), this.candidatePreview)
          }
          .indicator(true)
          .loop(false)
          .width('80%')
          .height('60%')

          Row({ space: 8 }) {
            Button($r('app.string.btn_cancel'))
              .fontSize(11)
              .onClick(() => {
                this.cancelSelection();
              })
            Button($r('app.string.btn_confirm'))
              .fontSize(11)
              .enabled(!this.isLoading)
              .onClick(() => {
                this.confirmSelection();
              })
          }
          .width('72%')
          .justifyContent(FlexAlign.Center)
        }
        .width('100%')
        .height('100%')
        .padding({ top: 14, bottom: 14 })
        .justifyContent(FlexAlign.Center)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.app_bg'))
  }
}
