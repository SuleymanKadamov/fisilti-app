# Fısıltı — Audiobooks & E-books

Fısıltı ("whisper" in Turkish) is a subscription app that brings world classics together as **both audiobooks and e-books** in one place. You can listen on the go, switch to reading at the same spot, save quotes, and pick up exactly where you left off. Every book is available in five languages.

**Live web version:** https://kitap-app.expo.app

Built with Expo (React Native), it runs on iOS and Android phones and tablets, and on the web. Purchases, downloads and reminders work only on mobile.

---

## Features

### Listening
- AI-narrated audiobooks with a choice of narrators
- Playback speed control and a sleep timer
- Background playback with lock-screen and headphone controls
- Offline downloads

### Reading
- Day, sepia and night themes, with adjustable font size
- Read-along text that follows the narration
- Save quotes with notes, organize them into collections and share them as image cards
- Right-to-left layout for Arabic

### Five languages
- **Book languages:** Türkçe, English, Oʻzbekcha, العربية, Español
- **Interface languages:** Türkçe (default), English, Oʻzbekcha
- Search across all five languages, 11 categories

### Habits & progress
- Daily goals and streaks, yearly goal, statistics and badges
- A "FINISHED" stamp when you complete a book
- Weekly summary, reminders and sync across devices

### Family & kids
- Family plan with up to 3 adult profiles. A kids profile is free on every plan
- PIN-protected kids mode with age-appropriate tales, read-together mode, bedtime story time and badges
- No purchases or external links inside kids mode

### Subscription
- Monthly, yearly and family plans with a 7-day free trial
- The first chapter of every book is free

### Account & privacy
- Google sign-in (no passwords). Demo mode works without a backend
- In-app account deletion
- No ads, no tracking

---

## Tech stack

| Layer | Technology |
|---|---|
| App | [Expo](https://expo.dev) SDK 58, React Native 0.88, React 19, TypeScript |
| Navigation | Expo Router (file-based routing) |
| State | Zustand, AsyncStorage, Expo SecureStore (Keychain / Keystore) |
| Media | expo-audio, expo-video, expo-file-system, react-native-svg |
| Backend | [Supabase](https://supabase.com): Postgres with Row Level Security, Auth (Google OAuth, PKCE), Storage, Edge Functions (Deno) |
| Payments | [RevenueCat](https://www.revenuecat.com) (App Store and Google Play). Subscriptions are written only by a server webhook |
| Email | [Resend](https://resend.com) (birthday emails sent by a scheduled Edge Function) |
| Narration | AI text-to-speech: Google Chirp 3 HD / Gemini, Azure Speech (Uzbek), ElevenLabs |
| Build & hosting | EAS Build, EAS Hosting for the web version |
| Testing | PGlite-based database security tests (`npm run test:db`) |

---

## Getting started

```bash
npm install
npx expo start
```

Scan the QR code with **Expo Go**, or press `w` to open the web version.

Without a `.env` file the app runs in **demo mode**: a demo account is created instead of Google sign-in, and all data stays on the device.

### Environment variables

Copy the example files and fill them in. Real `.env*` files are git-ignored and never committed.

| File | Used by | Contents |
|---|---|---|
| `.env.example` → `.env` | The app | Supabase URL and public (anon) key, RevenueCat public keys |
| `.env.audio.example` → `.env.audio` | Narration scripts in `scripts/` | Supabase secret key, Azure, Gemini, Google TTS, OpenRouter, ElevenLabs keys |
| `supabase/.env.example` → `supabase/.env` | Supabase Edge Functions | Cron secret, Resend, RevenueCat webhook secret, Google OAuth |

Only the public Supabase anon key ships with the app. Secret keys are used only by server functions and local scripts.

### Useful scripts

| Command | Description |
|---|---|
| `npm run web` | Start the web version |
| `npm run typecheck` | TypeScript check |
| `npm run lint` | Lint |
| `npm run test:db` | Run database security (RLS) tests locally |
| `npm run seed` | Generate seed SQL for the sample books |
| `npm run audio` | Generate narration audio |

---

## Project structure

```
src/
  app/          Screens (Expo Router)
  components/   UI components
  lib/          Supabase, audio, purchases, pricing
  store/        App state (Zustand)
  theme/        Colors, typography, spacing
  i18n/         Interface translations
  data/         Sample books and legal texts
supabase/
  migrations/   Database schema and security policies
  functions/    Edge Functions (birthday-emails, delete-account, revenuecat-webhook)
  tests/        Database security tests
scripts/        Narration and content tools
content/        Book source files
legal-site/     Privacy policy and terms pages
store/          App Store / Google Play listing assets
```

---

## Security highlights

- Row Level Security on every table. Users can only read and change their own data
- The app cannot grant itself a subscription. Only the RevenueCat webhook writes subscriptions, and locked chapters are enforced in the database
- Session tokens are stored in the iOS Keychain / Android Keystore
- Kids-mode PINs are stored as salted SHA-256 hashes, with back-off after failed attempts
- Accounts under 13 are rejected by both the app and the database

---

## License

MIT. See [LICENSE](LICENSE).
