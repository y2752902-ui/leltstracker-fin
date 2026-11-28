# IELTS Tracker V3

A minimal, responsive IELTS score tracker built with React, TypeScript, Vite and Supabase.

## Features
- Email/password sign-up and sign-in
- Cloud-synced records scoped to the signed-in user with Supabase Row Level Security
- Listening, Reading and Speaking practice records
- Writing Task 1 / Task 2 records (title, question type, band and feedback; essay text is not stored)
- Overview, recent records, score trend and statistics

## 1. Supabase setup
1. Create or open your Supabase project.
2. In **SQL Editor**, run `supabase/schema.sql` once.
3. In **Project Settings → API** (or the project's API keys page), copy the Project URL and the `sb_publishable_...` key.

## 2. Local/Codespaces environment
Create a file named `.env` in the same folder as `package.json`:

```env
VITE_SUPABASE_URL=https://YOUR_PROJECT_ID.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=YOUR_SB_PUBLISHABLE_KEY
```

Never commit `.env`. The `.gitignore` file excludes it. Never put a Supabase `sb_secret_...` or `service_role` key in frontend code or any `VITE_` variable.

## 3. Run
```bash
npm install
npm run dev -- --host 0.0.0.0
```

In Codespaces, use the forwarded port shown by the Ports panel (Vite defaults to port 5173).

## 4. Deploy to Vercel
1. Push this project folder to a **private** GitHub repository.
2. Import the repository at https://vercel.com/.
3. In Vercel project **Settings → Environment Variables**, add:
   - `VITE_SUPABASE_URL` = your Supabase Project URL
   - `VITE_SUPABASE_PUBLISHABLE_KEY` = your `sb_publishable_...` key
4. Redeploy after adding environment variables.
5. In Supabase **Authentication → URL Configuration**, set the Vercel URL as the Site URL and add it to Redirect URLs if required.

## Notes
- If Supabase email confirmation is enabled, sign-up may require confirming the email. Login itself uses email and password.
- The app stores Writing metadata and feedback, not the essay text.
- The displayed overall estimate averages the latest available score for each of the four skills and rounds to the nearest 0.5. It is an estimate, not an official IELTS result calculation for every edge case.
