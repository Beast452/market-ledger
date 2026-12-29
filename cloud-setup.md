# Cloud accounts and sales sync

Market Ledger uses Supabase project `vdxxcpyiigxtjbruuqms` for email/password sign-in and sales storage.

## What will be added after connection

- Email and password sign-up and sign-in
- Sales rows owned by the signed-in account
- Sales loaded from Supabase when the user signs in on another device
- A user menu with sign-out

## Security model

`supabase-schema.sql` documents the `sales` table and row-level security policies. Every database operation is limited to the signed-in user's own records. The browser uses a Supabase publishable key; no service-role secret is placed in the website.

Before public launch, add the GitHub Pages site URL to Supabase Authentication's Site URL and Redirect URLs. Email confirmations should return to that URL. Do not put Supabase secret or service-role keys, or Stripe secret keys, in the static website.
