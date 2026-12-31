# SHNIT Core-app

Flutter-проєкт платформи **SHNIT** із ядром **CORE**, смарт-контрактом `SNTToken.sol` та автоматичною збіркою Android APK через GitHub Actions.

## Як зібрати APK на GitHub
1. Завантажте всі файли з цього архіву в корінь репозиторію (разом із папкою `.github/workflows/build.yml`).
2. Відкрийте вкладку **Actions** у репозиторії GitHub.
3. Workflow **Build Flutter App** автоматично згенерує папку `android/`, підтягне залежності, збере `app-release.apk` та збереже його в **Artifacts**.
