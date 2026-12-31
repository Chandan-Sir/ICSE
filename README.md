# Setup guide
## 1. Database and login (Supabase, free)
1. Create a project at supabase.com (Mumbai region).
2. SQL Editor: paste all of setup.sql and Run.
3. Authentication > Sign In / Providers > Email: turn OFF "Confirm email".
4. Copy the Project URL and anon/publishable key into config.js.

## 2. GitHub Pages
1. Create a public repository and upload all these files.
2. Settings > Pages: Deploy from branch `main`, folder `/`. Custom domain: chandansir.in

## 3. Domain DNS (where you bought chandansir.in)
- Four A records for `@`: 185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153
- CNAME record `www` -> YOUR-GITHUB-USERNAME.github.io
- After it works, tick "Enforce HTTPS" in GitHub Pages.

## 4. Make yourself admin
Register on your site, then run in Supabase SQL Editor:
    update profiles set role='admin', approved=true
    where id=(select id from auth.users where email='YOUR-EMAIL');

## 5. Score emails
Submit one test. FormSubmit sends an activation mail to crai77@gmail.com; click the link once.
