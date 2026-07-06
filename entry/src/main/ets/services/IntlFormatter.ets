export class IntlFormatter {
  static getCurrentLocaleTag(): string {
    return new Intl.DateTimeFormat().resolvedOptions().locale;
  }
}
