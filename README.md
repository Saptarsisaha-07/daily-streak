# 🔥 Daily Streak

A Duolingo-style daily streak tracker. Plan tasks by category, finish a set percentage of them each day to grow your streak, earn XP and gems, use streak savers, and see your consistency on a heatmap. Sign in with email and your data follows you across devices.

**Stack:** plain HTML/CSS/JavaScript (no build step) + [Supabase](https://supabase.com) (email auth + Postgres) + [Vercel](https://vercel.com) hosting.

## Features
- Categories with tasks, different tasks for each day, plan up to 14 days ahead
- Day counts when you finish your chosen percentage of tasks (default 65%)
- Streak savers (earn one every 7 days or buy with gems), XP and gems
- Heatmap of the last 3, 6 or 12 months with a percentage for each day
- Automatic rollover at midnight
- Email login, per-user private data, live sync between devices
- Works without an account in local-only mode if `config.js` is left empty

## Files
| File | Purpose |
|---|---|
| `index.html` | The whole app |
| `config.js` | Your Supabase URL and anon key |
| `schema.sql` | Table and security rules for Supabase |

## Setup

### 1. Create the Supabase project
1. Sign up at supabase.com and create a new project.
2. Open **SQL Editor**, paste the contents of `schema.sql`, and run it.
3. Open **Project Settings → API** and copy the **Project URL** and the **anon / publishable** key.
4. Put them in `config.js`.

### 2. Test locally
```bash
python3 -m http.server 8000
# open http://localhost:8000
```
In Supabase go to **Authentication → URL Configuration** and add `http://localhost:8000` to the redirect URLs while testing.

### 3. Push to GitHub
```bash
git init
git add .
git commit -m "Daily streak app"
git branch -M main
git remote add origin https://github.com/<you>/<repo>.git
git push -u origin main
```
The anon key is designed to be public, so committing `config.js` is fine as long as Row Level Security is on (the SQL does this). Never commit a `service_role` key.

### 4. Deploy on Vercel
1. In Vercel choose **Add New → Project** and import your GitHub repo.
2. Framework preset: **Other**. No build command and no output directory are needed.
3. Deploy.
4. Back in Supabase, **Authentication → URL Configuration**: set **Site URL** to your Vercel URL and add it to the redirect URLs. This makes magic links and confirmation emails return to your site.

## Notes
- By default Supabase asks new users to confirm their email. You can change this under **Authentication → Providers → Email**.
- Supabase's built-in email sender has low sending limits meant for testing. For real users, add your own SMTP provider under **Authentication → SMTP Settings**.
- Free-tier limits and pausing rules change, so check Supabase's current pricing page.
- Sync is last-write-wins: if two devices change things at nearly the same time, the later change is kept.
- Dates use the device's local time.
