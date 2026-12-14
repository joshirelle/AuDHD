# AuDHD

Offline na gabay sa bahay para sa mga magulang ng batang may autism
o ADHD. Ginawa para sa mga pamilyang Pilipino na malayo o hindi kayang bayaran
ang therapy center.

Hindi ito nagsasabi kung may autism o ADHD ang bata. Tulong ito sa pag-obserba
sa bahay at sa pagkukwento sa doktor.

## Laman

- Mga gawaing pansensory na may timer, paliwanag, at paalala sa kaligtasan
- Visual schedule na may larawan para sa mga gawain sa maghapon
- Tala ng ugali: ang nangyari bago, ang ginawa ng bata, at ang nangyari pagkatapos
- Checklist ng pandama at ang buod nito
- Milestone checklist ayon sa edad
- Mood kada araw at sistema ng bituing pabuya
- PDF na ulat na dadalhin sa developmental pediatrician
- 12 wika: English, Filipino, Spanish, Arabic, Chinese, Hindi, Portuguese, French, Indonesian, Russian, Japanese at Dari. English ang default sa bagong install. Pagkatapos ng onboarding, buksan ang Settings sa cog katabi ng bituin para pumili ng bansa; awtomatikong itatakda ang wika sa mother tongue ng karamihan doon, at maaari itong palitan sa language dropdown. Tingnan ang [docs/localization.md](docs/localization.md).
- Searchable ang country dropdown sa Settings
- Gabay lamang ng DSWD ang ipinapakita kapag Pilipinas ang piniling bansa

## Privacy

Walang `INTERNET` permission ang app. Walang account, walang ads, walang
analytics. Nananatili sa telepono ang lahat ng datos. Tingnan ang
[Patakaran sa Privacy](docs/privacy-policy.md).

## Pagbuo

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Ang release build ay nangangailangan ng `android/key.properties`, na hindi
kasama sa repo na ito.

## Screening

Hindi kasama sa app ang screening. Tingnan ang [NOTICE.md](NOTICE.md).

## Lisensya

Tingnan ang [NOTICE.md](NOTICE.md) para sa mga materyal na hindi pag-aari ng
proyektong ito.