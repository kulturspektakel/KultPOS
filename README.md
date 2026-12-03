# KultPOS

iPad-Kassen-App (SwiftUI) mit Kartenzahlung über das [SumUp iOS SDK](https://github.com/sumup/sumup-ios-sdk).

## Voraussetzungen

- Xcode 26 / iOS 26
- Ein SumUp-Händlerkonto und ein eigener **SumUp Affiliate Key**

## Einrichtung

1. Repository klonen und `KultPOS.xcodeproj` öffnen.
2. Secrets-Datei aus der Vorlage anlegen:

   ```bash
   cp Config/Secrets.example.xcconfig Config/Secrets.xcconfig
   ```

3. In `Config/Secrets.xcconfig` den eigenen Affiliate Key eintragen:

   ```
   SUMUP_AFFILIATE_KEY = dein-affiliate-key
   ```

   Den Key erstellst du unter <https://me.sumup.com/developers>. Er muss für die
   Bundle-ID der App registriert sein — passe daher `PRODUCT_BUNDLE_IDENTIFIER`
   und dein Development Team in den Target-Einstellungen an.

4. Bauen und starten.

`Config/Secrets.xcconfig` ist in `.gitignore` eingetragen und darf nie committet werden.
Fehlt der Key, meldet die App das beim Start (Debug-Builds stoppen mit einer Assertion).

### Wie es funktioniert

`Config/Base.xcconfig` ist die Basis-Konfiguration des Targets und bindet
`Secrets.xcconfig` optional ein. Der Wert landet über `Config/Info.plist`
(`SumUpAffiliateKey`) im App-Bundle und wird von `AppSecrets` gelesen.

> Hinweis: Ein Affiliate Key ist im fertigen App-Bundle immer auslesbar. Dieses
> Setup verhindert nur, dass er im Repository landet.
