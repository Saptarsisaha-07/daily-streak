# 🔥 Daily Streak

> **A Duolingo-style daily habit and streak tracker with real-time cross-device cloud sync, gamified rewards, and an interactive consistency heatmap.**

[![Live App](https://img.shields.io/badge/Live%20Demo-Vercel-000000?logo=vercel)](https://daily-streak-beryl.vercel.app)
[![Frontend](https://img.shields.io/badge/Frontend-HTML5%20%7C%20CSS3%20%7C%20Vanilla%20JS-ff6a00)](index.html)
[![Backend](https://img.shields.io/badge/Backend-Supabase%20Postgres%20%2B%20Realtime-3ecf8e?logo=supabase)](https://supabase.com)
[![Auth](https://img.shields.io/badge/Auth-Google%20OAuth%20%2B%20Email%20%2B%20PKCE-4285F4)](https://supabase.com/docs/guides/auth)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)

**Author:** [Saptarsi Saha](https://github.com/Saptarsisaha-07)

---

## Overview

**Daily Streak** is a zero-build, zero-dependency web application built with vanilla HTML5, CSS3, and JavaScript, backed by **Supabase** (PostgreSQL, Row Level Security, Auth, and Realtime) and hosted on **Vercel**. Organize daily tasks by category, hit your customizable completion threshold each day to grow your streak, earn XP and gems, protect streaks with savers, and inspect your consistency across 3, 6, or 12 months.

- **Live App:** [https://daily-streak-beryl.vercel.app](https://daily-streak-beryl.vercel.app)
- **Privacy Policy:** [https://daily-streak-beryl.vercel.app/privacy](https://daily-streak-beryl.vercel.app/privacy)

---

## Features

### 1. Authentication & Cross-Device Cloud Sync
- **Multiple Sign-In Options:** Sign in with **Google OAuth** (PKCE flow), **Email & Password**, or passwordless **Magic Link**.
- **Real-Time Multi-Device Sync:** Changes sync automatically to Supabase PostgreSQL and propagate live across open devices via Supabase Realtime (`postgres_changes`).
- **Offline / Guest Mode & Seamless Migration:** Use the app immediately in browser `localStorage` without an account; tasks added in Guest Mode merge automatically when you sign in.
- **Persistent Sessions & Clean Logout:** Sessions persist across reloads and flush any pending edits before signing out.

### 2. Streak Tracking, Savers & Gamification
- **Dynamic Daily Goal:** Adjust the daily task completion percentage required to keep your streak (`10%` – `100%`, default `65%`).
- **XP & Gems Rewards:** Earn `+10 XP` and `+5 💎` per completed task, plus a `+20 XP` / `+20 💎` daily streak-goal bonus.
- **Streak Savers (`🧊`):** Hold up to `2` savers to automatically protect your streak when you miss a day—earn one every 7-day streak milestone or buy one for `60 💎`.
- **Timezone-Aware Midnight Rollover:** Automatically rolls days forward in your local timezone, evaluates missed/protected days, and carries category templates into the next day.

### 3. 14-Day Planning & Interactive Heatmap
- **14-Day Task Planner:** Switch between **Today** and up to 13 upcoming days to pre-plan category tasks.
- **Interactive Consistency Heatmap:** Inspect the last **3**, **6**, or **12** months; click any day square to view task completion counts, percentages, and saver status.
- **Automatic Dark & Light Theme:** Adapts seamlessly to system color scheme preferences (`prefers-color-scheme`).

### 4. Database Security & Hosting Hardening
- **Strict Row Level Security (RLS):** Every signed-in user can `SELECT`, `INSERT`, `UPDATE`, and `DELETE` only their own row in `public.streak_state` (`(select auth.uid()) = user_id`), with all `anon` table privileges revoked.
- **Server-Maintained Timestamps:** `trg_streak_state_updated_at` (`SECURITY INVOKER`, pinned `search_path`) keeps `updated_at` accurate on updates.
- **Vercel Security Headers & Static Filtering:** Enforces `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, and `Referrer-Policy: strict-origin-when-cross-origin` via `vercel.json`, while `.vercelignore` prevents `schema.sql` and repository docs from being served publicly.

---

## Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Frontend** | Vanilla HTML5, CSS3, JavaScript (single-page static app, zero build step) |
| **Client SDK** | `@supabase/supabase-js` v2.45.4 (UMD via jsDelivr) |
| **Database & Sync** | Supabase PostgreSQL (`jsonb` state store) + Row Level Security + Realtime |
| **Authentication** | Supabase Auth (Google OAuth 2.0 PKCE, Email/Password, Magic Link OTP) |
| **Hosting** | Vercel (static deployment with `cleanUrls` & security headers) |

---

## Setup & Self-Hosting

### 1. Create the Supabase Project & Schema
1. Create a free project at [supabase.com](https://supabase.com).
2. Open the **SQL Editor**, paste the contents of [`schema.sql`](schema.sql), and run it to create `public.streak_state`, RLS policies, least-privilege grants, the `updated_at` trigger, and the Realtime publication.

### 2. Configure Authentication
1. In Supabase, go to **Authentication → Sign In / Providers** and enable **Email** and/or **Google** (with your Google Cloud OAuth Client ID & Secret and Supabase callback URL `https://<project-ref>.supabase.co/auth/v1/callback`).
2. Under **Authentication → URL Configuration**, set **Site URL** to your production domain and add both your production URL (`https://<your-app>.vercel.app/**`) and local dev URL (`http://localhost:**`) to **Redirect URLs**.

### 3. Add Public Client Config
Update [`config.js`](config.js) with your Supabase Project URL and public publishable/anon key (leave empty to run in local-only mode):

```js
window.APP_CONFIG = {
  SUPABASE_URL: "https://<project-ref>.supabase.co",
  SUPABASE_ANON_KEY: "<your-publishable-or-anon-key>"
};
```

*(Never place a `service_role` or secret key in `config.js`.)*

### 4. Run Locally or Deploy to Vercel
```powershell
# Run locally with any static file server (e.g. Python)
python -m http.server 8765
# Open http://localhost:8765
```
For production hosting, import the repository into [Vercel](https://vercel.com) with Framework Preset **Other** (no build command or output directory needed).

---

## Project Structure

```text
streak-app/
├── index.html          # Complete SPA (UI, styles, state engine, auth, cloud & realtime sync)
├── privacy.html        # Public privacy policy page (served at /privacy)
├── config.js           # Public Supabase URL & publishable client key
├── schema.sql          # Supabase Postgres schema, RLS policies, grants, trigger & realtime setup
├── vercel.json         # Clean URLs and HTTP security headers
├── .vercelignore       # Excludes schema.sql, docs, and license from public Vercel serving
├── .gitignore          # Local ignores
├── LICENSE             # MIT License (Copyright (c) 2026 Saptarsi Saha)
└── README.md           # Project documentation
```

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.
