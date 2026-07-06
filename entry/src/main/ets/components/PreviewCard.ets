import { LocalePreviewResult } from '../model/LocalePreviewResult';

@Builder
export function PreviewCard(eyebrow: string, accentColor: ResourceColor, result: LocalePreviewResult | null) {
  Column({ space: 4 }) {
    Text(eyebrow)
      .fontSize(9)
      .fontWeight(FontWeight.Bold)
      .letterSpacing(1)
      .fontColor(accentColor)

    if (result) {
      Text(result.dateTimeText)
        .fontSize(13)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.font_primary'))
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })

      Row({ space: 3 }) {
        Text('🔔')
          .fontSize(10)
        Text(result.notificationText)
          .fontSize(10)
          .fontColor($r('app.color.font_secondary'))
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .layoutWeight(1)
      }
      .width('100%')

      Row({ space: 3 }) {
        Text('💰')
          .fontSize(10)
        Text(result.currencyText)
          .fontSize(10)
          .fontColor($r('app.color.font_secondary'))
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .layoutWeight(1)
      }
      .width('100%')
    } else {
      LoadingProgress()
        .width(18)
        .height(18)
        .color(accentColor)
    }
  }
  .width('100%')
  .padding(6)
  .borderRadius(14)
  .backgroundColor($r('app.color.list_item_bg'))
  .border({ width: 1, color: accentColor })
  .alignItems(HorizontalAlign.Start)
}
