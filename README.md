# Badminton Tayo — deployment guide

This is a mobile-friendly, link-shareable badminton open-play web app. It uses Supabase for shared online data and can be hosted on Vercel.

## Included features
- Create a session with venue, date, time, singles/doubles format and court count
- Join by session code or shareable URL
- Shared player list with live updates
- Generate the next round across available courts
- Record and update match scores
- Player leaderboard (matches, wins, losses and points)

## 1. Create the shared database
1. Create a free project at https://supabase.com/.
2. In the project, open **SQL Editor**.
3. Paste all contents of `supabase.sql` and run it.
4. Open **Project Settings → API** (or **Connect**) and copy:
   - Project URL
   - `anon` / publishable public key

The SQL enables public link-based access so participants can join and see scores without accounts. This is suitable only for casual sessions with non-sensitive information. Anyone with the app URL can read session data, and anyone who knows a session code can join; do not put private information in the app.

## 2. Connect the app
Open `index.html` and find:
```js
const SUPABASE_URL = 'YOUR_SUPABASE_URL';
const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
```
Replace the placeholders with your Supabase Project URL and anon/public key. The anon key is designed for browser use; never put a Supabase service-role key in this file.

## 3. Publish it on Vercel
1. Create a GitHub repository and upload `index.html` and `supabase.sql` (the SQL file is for setup/reference).
2. Go to https://vercel.com/ and import that repository.
3. Use the default settings; no build command is needed for this static site.
4. Deploy. Vercel will provide a public URL you can share.
5. Open the public URL, create a test session, and join it from another device to verify shared sync.

## Notes / current starter limitations
- This version is a working starter, not a managed production service.
- There is no organizer login or role-based admin control yet. Anyone with the link can submit scores; anyone can join with a name.
- Round generation creates a new round and prioritizes players with fewer prior appearances. It does not yet optimize partner/opponent repeats or prevent a player appearing in consecutive rounds.
- Scores are editable by anyone with the session link.
- Add stronger access controls before using this for paid tournaments or private events.
