# InvoiceFlow setup: Supabase + Google (about 30 minutes, all free)
Created by Paulo

Do the steps in order. Keep a notepad open: you will copy a few values between sites.

## Part 1. Supabase (your database and logins)
1. Go to supabase.com, sign up, and create a new project. Pick a region close to your users and save the database password.
2. Open **SQL Editor > New query**, paste everything from `schema.sql`, and press **Run**. You should see "Success".
3. Open **Project Settings > API**. Copy the **Project URL** and the **anon / publishable key**.
4. Open `config.js` in this folder and paste them between the quotes. Never use the `service_role` key.

## Part 2. Put the app online (Netlify)
1. Go to app.netlify.com/drop and drag this whole folder onto the page.
2. Copy your link, for example `https://your-app.netlify.app`.

## Part 3. Tell Supabase your app address
In Supabase open **Authentication > URL Configuration** (menu names may shift slightly over time):
- **Site URL**: your Netlify link.
- **Redirect URLs**: add your Netlify link with `/**` at the end, for example `https://your-app.netlify.app/**`.

Email sign-up works now. By default Supabase asks new users to confirm their email. That is good for real use. For quick testing you can turn it off under Authentication > Sign In / Providers > Email.

## Part 4. Google Cloud (for "Continue with Google")
1. Go to console.cloud.google.com and create a project.
2. Open **APIs & Services > OAuth consent screen** (also shown as "Google Auth Platform"). Choose **External**. Fill in the app name (InvoiceFlow), your email, and save.
3. Open **Credentials > Create credentials > OAuth client ID > Web application**.
   - **Authorized JavaScript origins**: your Netlify link.
   - **Authorized redirect URIs**: `https://YOUR-PROJECT-REF.supabase.co/auth/v1/callback`
     (Supabase shows this exact URL on its Google provider page. Copy it from there.)
4. Press Create, then copy the **Client ID** and **Client secret**.
5. In Supabase open **Authentication > Providers > Google**, switch it on, paste the Client ID and Client secret, and Save.
6. Back in Google Cloud, set the consent screen to **In production** (Publish app). Until you do, only test users you list can sign in with Google.

## Part 5. Test it
1. Open your Netlify link, create an account, add an invoice.
2. Open the link on a second device and sign in. Your invoice should be there.
3. Press Install app, switch on airplane mode, and open it. You can still view and add invoices, and they sync when you reconnect.

## Good to know
- Your invoices are protected by row level security, so one user cannot read another user's data, even though the anon key is public.
- Free Supabase projects can pause after a period with no activity. Open the dashboard to wake it. Paid plans do not pause.
- Supabase's built-in email sender has low limits. For a real client, connect a proper email service in Authentication > SMTP.
- When you edit any file, change `invoiceflow-v3` to `invoiceflow-v4` in `sw.js`, then re-upload, so phones get the update.
