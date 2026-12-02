<div align="center">

<img src="Telegram/Telegram-iOS/DefaultAppIcon.xcassets/AppIconLLC.appiconset/Garantgram.png" width="112" height="112" alt="Garantgram" />

# Garantgram

Независимый модифицированный клиент Telegram для iOS в строгом монохромном стиле.

[![Release](https://img.shields.io/github/v/release/Garantka4/Garantgram?style=for-the-badge&label=Release&color=111111&labelColor=000000)](https://github.com/Garantka4/Garantgram/releases/latest)
[![iOS](https://img.shields.io/badge/iOS-15.0%2B-111111?style=for-the-badge&labelColor=000000)](https://github.com/Garantka4/Garantgram)
[![Download IPA](https://img.shields.io/badge/Download-Garantgram.ipa-ffffff?style=for-the-badge&labelColor=000000)](https://github.com/Garantka4/Garantgram/releases/latest/download/Garantgram.ipa)
[![Website](https://img.shields.io/badge/Site-garantka4.github.io-111111?style=for-the-badge&labelColor=000000)](https://garantka4.github.io/Garantgram/)

</div>

---

## Возможности

- **Ghost Mode** — чтение сообщений без второй галочки, скрытие онлайна и статуса набора/записи, анонимный просмотр историй. Сообщения отмечаются прочитанными только при ответе, реакции или нажатии «Прочитать».
- **Без рекламы** — спонсорские сообщения отключены на уровне сетевого ядра (`TelegramCore`).
- **Независимое приложение** — отдельный Bundle ID (`org.garantka.garantgram`), работает рядом с официальным Telegram без конфликтов.
- **Монохромный интерфейс** — чёрно-белая тема, бесплатные альтернативные иконки и упрощённый таб-бар.
- **Прямая связь** — трафик идёт напрямую на официальные серверы Telegram без сторонних прокси и аналитики.

---

## Установка

Актуальный файл всегда в [Releases](https://github.com/Garantka4/Garantgram/releases/latest).

1. **С компьютера (бесплатно):** установите `Garantgram.ipa` через [Sideloadly](https://sideloadly.io/) (подпись бесплатным Apple ID действует 7 дней).
2. **С телефона (без ПК):** подпишите `Garantgram.ipa` через личный сертификат (ESign / Feather / SideStore) или установите через TrollStore.
3. После установки включите доверие сертификату: *Настройки → Основные → VPN и управление устройством* (и *Режим разработчика* в *Конфиденциальности и безопасности*).

> **Уведомления:** не удаляйте официальный Telegram с устройства — он получает мгновенные push-уведомления, а общаться можно в Garantgram.

---

## Сборка

Собирается через Bazel в GitHub Actions ([`build.yml`](.github/workflows/build.yml)):

```bash
gh workflow run build.yml -R Garantka4/Garantgram
```

Лицензия: [GNU General Public License v2.0](LICENSE).
