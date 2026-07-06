import { LocalePreviewResult } from '../model/LocalePreviewResult';

interface LocaleLabels {
  notif: string;
  amount: string;
}

function buildLabels(): Map<string, LocaleLabels> {
  const labels = new Map<string, LocaleLabels>();
  const trTR: LocaleLabels = { notif: 'Bildirim', amount: 'Tutar' };
  labels.set('tr-TR', trTR);
  const enUS: LocaleLabels = { notif: 'Notifications', amount: 'Amount' };
  labels.set('en-US', enUS);
  const enGB: LocaleLabels = { notif: 'Notifications', amount: 'Amount' };
  labels.set('en-GB', enGB);
  const deDE: LocaleLabels = { notif: 'Benachrichtigungen', amount: 'Betrag' };
  labels.set('de-DE', deDE);
  const arSA: LocaleLabels = { notif: 'الإشعارات', amount: 'المبلغ' };
  labels.set('ar-SA', arSA);
  const jaJP: LocaleLabels = { notif: '通知', amount: '金額' };
  labels.set('ja-JP', jaJP);
  return labels;
}

function buildNotifTemplates(): Map<string, Map<string, string>> {
  const templates = new Map<string, Map<string, string>>();

  const trTR = new Map<string, string>();
  trTR.set('other', '{count} bildirim');
  templates.set('tr-TR', trTR);

  const enUS = new Map<string, string>();
  enUS.set('one', '{count} notification');
  enUS.set('other', '{count} notifications');
  templates.set('en-US', enUS);

  const enGB = new Map<string, string>();
  enGB.set('one', '{count} notification received');
  enGB.set('other', '{count} notifications received');
  templates.set('en-GB', enGB);

  const deDE = new Map<string, string>();
  deDE.set('one', '{count} Benachrichtigung');
  deDE.set('other', '{count} Benachrichtigungen');
  templates.set('de-DE', deDE);

  const arSA = new Map<string, string>();
  arSA.set('zero', 'لا إشعارات');
  arSA.set('one', 'إشعار واحد');
  arSA.set('two', 'إشعاران');
  arSA.set('few', '{count} إشعارات');
  arSA.set('many', '{count} إشعارًا');
  arSA.set('other', '{count} إشعار');
  templates.set('ar-SA', arSA);

  const jaJP = new Map<string, string>();
  jaJP.set('other', '{count}件の通知');
  templates.set('ja-JP', jaJP);

  return templates;
}

function buildCurrencyMap(): Map<string, string> {
  const currencies = new Map<string, string>();
  currencies.set('tr-TR', 'TRY');
  currencies.set('en-US', 'USD');
  currencies.set('en-GB', 'GBP');
  currencies.set('de-DE', 'EUR');
  currencies.set('ar-SA', 'SAR');
  currencies.set('ja-JP', 'JPY');
  return currencies;
}

const LABELS: Map<string, LocaleLabels> = buildLabels();
const NOTIF_TEMPLATES: Map<string, Map<string, string>> = buildNotifTemplates();
const CURRENCY_BY_LOCALE: Map<string, string> = buildCurrencyMap();

export function formatForLocale(
  targetTag: string,
  notifCount: number,
  amount: number
): LocalePreviewResult {
  const currencyCode: string = CURRENCY_BY_LOCALE.get(targetTag) ?? 'USD';
  const fallbackLabels = LABELS.get('en-US') as LocaleLabels;
  const labels: LocaleLabels = LABELS.get(targetTag) ?? fallbackLabels;

  const dateTimeFormat = new Intl.DateTimeFormat(targetTag, { dateStyle: 'medium', timeStyle: 'short' });
  const currencyFormat = new Intl.NumberFormat(targetTag, { style: 'currency', currency: currencyCode });
  const pluralRules = new Intl.PluralRules(targetTag);

  const category: string = pluralRules.select(notifCount);
  const fallbackTemplates = NOTIF_TEMPLATES.get('en-US') as Map<string, string>;
  const localeTemplates: Map<string, string> = NOTIF_TEMPLATES.get(targetTag) ?? fallbackTemplates;
  const matched = localeTemplates.get(category);
  const otherForm = localeTemplates.get('other');
  const template: string = matched !== undefined ? matched : (otherForm !== undefined ? otherForm : '{count}');

  const notificationText = `${labels.notif}: ${template.replace('{count}', String(notifCount))}`;
  const currencyText = `${labels.amount}: ${currencyFormat.format(amount)}`;

  const result: LocalePreviewResult = {
    localeTag: targetTag,
    dateTimeText: dateTimeFormat.format(new Date()),
    currencyText,
    notificationText
  };
  return result;
}
