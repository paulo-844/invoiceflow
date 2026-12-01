# InvoiceFlow

A mobile-friendly invoicing app for freelancers and small businesses. Create invoices, track who has paid, and see your income at a glance. It installs on your phone like an app and keeps working offline.

**Live demo:** https://thriving-longma-6352cf.netlify.app

![InvoiceFlow screenshot](screenshot.png)

## Features

- Create, edit and delete invoices with line items, discounts and tax
- Status tracking: unpaid, overdue and paid
- Dashboard with totals and an income chart for the last 6 months
- Search invoices by client or invoice number, and filter by status
- Print an invoice or save it as a PDF to send to a client
- Sign in with email and password, or with Google
- Installable as a Progressive Web App (PWA)
- Works offline: changes are saved on the device and sync when you reconnect
- Light and dark mode, and a layout that adapts to phone screens

## Built with

| Part | Tool |
| --- | --- |
| Front end | HTML, CSS and JavaScript (no framework) |
| Login and database | Supabase (Postgres and Auth) |
| Google sign-in | Google Cloud OAuth |
| Offline and install | Service worker and web app manifest |
| Hosting | Netlify |

## How it works

- **Accounts:** Supabase handles sign-up and login. Google sign-in uses OAuth.
- **Privacy:** Row level security is switched on in the database, so each user can only read and change their own invoices. The public (publishable) key in `config.js` is safe to expose because of these rules.
- **Offline:** A service worker caches the app files, and a local copy of your invoices is kept in the browser. Edits made offline are pushed to Supabase when the connection returns.

## Run it yourself

1. Create a free project at [supabase.com](https://supabase.com).
2. In the SQL Editor, run everything in `schema.sql`.
3. Copy your Project URL and publishable key from the project settings into `config.js`.
4. Host the folder anywhere that serves static files (for example, drag it onto [app.netlify.com/drop](https://app.netlify.com/drop)).
5. In Supabase, go to Authentication > URL Configuration and add your site address.
6. Optional: for Google sign-in, create an OAuth client in Google Cloud and add its Client ID and secret under Authentication > Providers > Google in Supabase.

Full step-by-step instructions are in `SETUP.md`.

## What I learned

- Setting up a database with row level security and the right access permissions
- Connecting login (email and Google OAuth) to a hosted app
- Turning a website into an installable, offline-capable PWA
- Fixing responsive layout problems on small screens
- Writing a privacy policy and publishing a Google sign-in consent screen

## Author

**Paulo**
Email: paulolabi78@gmail.com
