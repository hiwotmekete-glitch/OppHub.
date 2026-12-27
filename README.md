# OppHub

Opportunities for Ethiopian high school students: research, internships, competitions and programs, plus clubs and student work.

Built with React, Vite and Supabase, with help from an AI assistant.

## Run it
1. In Supabase SQL Editor, run `database/1_database.sql`, then `database/2_posts_update.sql`.
2. Copy `.env.example` to `.env` and add your project URL and publishable key.
3. `npm install`
4. `npm run dev`

On Windows PowerShell, use `npm.cmd` instead of `npm`.

## Publish
`npm run build`, then upload the `dist` folder to Netlify.

## Notes
- Clubs, work and comments stay hidden until `approved` is set to true.
- The search box matches words; it is not an AI model.
- Check opportunity details on official pages before applying.
- Re-running `1_database.sql` replaces the opportunities table contents.
