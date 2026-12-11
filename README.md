<div align="center">

# Flutter · 2026

**Мобильді қосымшалар жасау бойынша практикалар мен оқу жобалары**

Dart · Flutter · Provider · REST API · Async · Local storage

[Жобалар](#жобалар) · [Іске қосу](#іске-қосу) · [15-практика](docs/COURSE_GUIDE_KK.md#15-практика-interview-day)

</div>

---

## Таңдаулы жобалар

### StudyMeet — бірге оқуға арналған кездесулер

Студенттерге оқу кездесулерін қарауға, құруға және қатысуға арналған қосымша. Ашық және қараңғы тақырып, кездесу формасы және телефон мен планшетке бейімделетін интерфейс бар.

<p align="center">
  <img src="study_meet/docs/screenshots/phone_light.png" alt="StudyMeet — телефондағы ашық тақырып" width="260" />
  &nbsp;
  <img src="study_meet/docs/screenshots/phone_dark.png" alt="StudyMeet — телефондағы қараңғы тақырып" width="260" />
</p>

[Жоба және іске қосу](study_meet/README.md) · [Қазақша түсіндірме](study_meet/docs/EXPLANATION_KK.md) · [Қорғауға дайындық](study_meet/docs/DEFENCE_KK.md)

> Скриншоттар Flutter Web нұсқасынан алынған. Деректер жедел жадта сақталады: қайта іске қосқанда бастапқы 12 мысал қалпына келеді.

### Book Store — ортақ күй және себет

Кітап іздеу, екі экранға ортақ себет, санын өзгерту және жалпы соманы есептеу. Provider, `select` және `Consumer.child` арқылы күйді басқару практикасы.

<p align="center">
  <img src="practice_09/screenshot_books.png" alt="Book Store — кітаптар каталогы" width="260" />
  &nbsp;
  <img src="practice_09/screenshot_cart.png" alt="Book Store — себет" width="260" />
</p>

[Practice 09](practice_09/README.md) · [Түсіндірме және өлшеулер](practice_09/NOTES.md)

## Жобалар

Әр қалта — өзінің `pubspec.yaml` файлы бар бөлек Flutter жобасы.

| Жоба | Негізгі тақырып | Құжаттама / код |
| --- | --- | --- |
| **StudyMeet** | Оқу кездесулері, формалар, навигация, бейімделетін интерфейс | [README](study_meet/README.md) |
| **Practice 09 · Book Store** | Provider, ортақ себет, нысаналы қайта құру | [README](practice_09/README.md) |
| **Practice 10 · The Data Arrives Later** | Fake API, төрт күй, FutureBuilder, Stream және қауіпсіз сақтау | [README](practice_10/README.md) |
| **Practice 12 · Users** | Тұрақты баптаулар, secure storage, офлайн кэш, фото рұқсаттары | [Орнату нұсқаулығы](practice_12/README.md) |
| Practice 5 | Бастапқы Flutter практикасы | [Код](practice_5/lib) |
| Reactive Screen | Flutter экран практикасы | [Код](reactive_screen/lib) |
| Screens That Lead to Screens | Экрандар практикасы | [Код](screens_that_lead_of_screens/lib) |
| Users API | API оқу жобасы | [Код](users_api/lib) |

**Practice 12:** Android/iOS платформа қалталарын жасау және `platform_snippets/` баптауларын қолдану қажет. Толық қадамдар сол жобаның README файлында берілген.

## Іске қосу

Алдымен Flutter SDK және таңдалған платформаға қажетті құралдар орнатылған болуы керек.

```sh
git clone https://github.com/akoncore/Flutter_2026.git
cd Flutter_2026/practice_09
flutter pub get
flutter run -d chrome
```

Басқа жобаны іске қосу үшін оның қалтасына өтіңіз. Android құрылғысы немесе эмулятор үшін:

```sh
flutter devices
flutter run -d DEVICE_ID
```

`DEVICE_ID` орнына бірінші команда көрсеткен құрылғы идентификаторын қойыңыз. Репозиторий түбірінен `flutter run` орындалмайды — алдымен нақты жобаны таңдаңыз.

## Тексеру

Командаларды таңдалған жобаның ішінде орындаңыз:

```sh
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

`flutter test` тесттері бар жобаларға арналған. Practice 09 README-де 7 тест, Practice 10 README-де 13 тест сипатталған; бұл сандар осы README жаңартуы кезінде қайта орындалған тест нәтижесі емес.

## Курстық тапсырмалар

[15-практикаға арналған чеклист және Lab 2 / Final айырмашылығы →](docs/COURSE_GUIDE_KK.md)

Бұл репозиторийдегі практикалар Lab 2 немесе Final Project толық орындалды дегенді білдірмейді. Қол қойылған APK, релиз және тексеру нәтижелері тек нақты дайын болған кезде көрсетіледі.

---

<p align="center">Оқу жобалары · <a href="https://github.com/akoncore">akoncore</a></p>
