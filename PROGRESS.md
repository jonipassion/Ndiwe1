# NDIWE — Project Handoff (Last updated: Dec 27, 2026)

## Locked Brand & Product Decisions
- App Name: **Ndiwe** ("It's You") | Tagline: *Let Love Lead. Real people. Real intentions.*
- Launch: Harare 18+ only, first 400 users (200 women first + 3mo free Premium; men via waitlist).
- Colors: Deep Plum `#3D1338`, Coral Rose `#E85D75`, Warm Cream `#FAF6F2`, Gold `#D4AF37`.
- V1 Scope: 4 bottom tabs (`Discover`, `Matches`, `Chats` w/ Ndiwe Intro banner, `Profile`). Paced discovery (20 profiles/day, 10 likes/day). Discreet notifications on, no dynamic app icon or Incognito in V1.
- Distribution & Payments: Android APK (via GitHub Actions) + Web PWA for iOS/EcoCash (avoids Google Play Billing conflict). Manual EcoCash ($3 / $5 / $12 for 3m), duplicate TxID blocked, approval windows 8am/1pm/6pm/9pm.
- Privacy: Exact GPS in `user_private` (only rounded distance bands via `get_discover_feed` RPC). Verification selfies & payment proofs in private buckets; selfies deleted after approval. Client-side photo compression <=180KB. No phone numbers/links/money talk in bios or first messages.

## Current Setup Status
- [x] Supabase project created: `ndiwe-dev` (Publishable key copied; Secret key ready for `/admin`).
- [x] Local repo initialized at `~/ndiwe` with `admin/` (Next.js 16 + TS + Tailwind).
- [ ] Supabase SQL Editor: Run `supabase/schema.sql`.
- [ ] Supabase Storage: Create 3 private buckets (`profile-photos`, `verification-selfies`, `payment-proofs`).
- [ ] Supabase Auth -> Phone: Enable Phone + dummy Twilio + Test OTPs (`263771234567=123456`, no `+`) + future expiry date.
- [ ] Save `CLAUDE.md` and `supabase/schema.sql` into `~/ndiwe/`.
- [ ] Decide tomorrow: Build `admin/` Next.js + EcoCash/Admin first (low data) OR install Flutter (~800MB) + use GitHub Actions for `.apk`.

## Next Step Tomorrow
Finish the 3 checkboxes in Supabase, decide Option A (Next.js first) vs Option B (Flutter install), and run Prompt #1.
