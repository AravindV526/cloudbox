# CloudBox — classroom cloud storage demo

1. Revoke the secret key previously shared in chat (Settings > API Keys). It is not included or needed.
2. Open your CloudBox Supabase project > SQL Editor > New query. Paste setup.sql and run. Check Storage > cloudbox is private. Remove any other overly broad storage policies for this bucket; policies can combine permissively.
3. Authentication > Users > Add user > Create user. Enter an email and password you control; confirm the email. Create a second user for isolation testing.
4. The project URL and publishable key are already in script.js. Verify them against your dashboard.
5. Open the folder in VS Code. Install Live Server and open index.html with Live Server (localhost). Internet is required for Supabase and its JavaScript CDN.
6. Sign in, upload a small sample PDF, refresh, download and delete. Verify the file in Supabase Storage. Sign in as a second user and verify isolation.
7. Deploy: visit https://app.netlify.com/drop and upload a folder containing only index.html, style.css and script.js. Open the generated HTTPS URL on your phone. Use the same demo account to retrieve the uploaded file. Do not share personal files or passwords with the class.
8. Classroom demo: upload from laptop, refresh on phone, turn off laptop and download from phone. Explain cloud hosting, storage, API, authentication and authorization. The refresh button retrieves the latest files; this is not automatic real-time synchronization.

Free-tier limits and service availability apply. No custom server is required. This code is a teaching example, not a production file-sharing system. Live Supabase and Netlify deployment have not been tested by the author of this package.
