# BeatBot PWA + Android

Mobilní hudební knihovna v čistém HTML, CSS a JavaScriptu. Katalog používá demonstrační metadata; plné audio se získává pouze importem souborů uživatele.

## Web bez Node.js

Otevřete `index.html` dvojklikem. Obrazovky, vyhledávání, playlisty a import lokálních souborů fungují bez instalace a bez buildu.

Instalace PWA a offline service worker vyžadují kvůli zabezpečení prohlížečů HTTPS nebo localhost.

## Volitelný lokální server / PWA

Po instalaci Node.js 20+:

Na Windows lze po instalaci Node.js kliknout pravým tlačítkem na `start.ps1` a zvolit **Spustit v PowerShellu**, případně v terminálu spustit:

```powershell
.\start.ps1
```

Ruční spuštění:

```bash
npm install
npm run dev
```

Produkční build:

```bash
npm run build
```

Obsah složky `dist` lze nasadit na `app.beatbot.cz`. PWA manifest a service worker jsou již součástí projektu.

## Android APK / AAB

Je potřeba Android Studio a Android SDK. Při prvním sestavení:

```bash
npm install
npm run build
npm run android:add
npm run android:open
```

Při dalších změnách stačí `npm run android:sync` a `npm run android:open`. V Android Studiu poté použij **Build > Generate Signed Bundle / APK**.

## Napojení reálných dat

UI je připravené pro katalogové API, ale neobsahuje klíče třetích stran. Produkční backend by měl zajišťovat autentizaci, proxy volání katalogů a ukládání metadat. Spotify, Apple Music ani Beatport nepoužívejte jako zdroj neoprávněných plných audio souborů.
