# Lightweight PaaS adapter

For your own products where launch speed matters more than enterprise fit. Use when the SoAW says `cloud: paas`.

- Frontend and edge functions: Vercel or Netlify.
- Backend and database: Supabase or Neon Postgres.
- Auth: the platform's auth or Auth0.
- IaC: Terraform providers where they exist. Otherwise an idempotent `scripts/provision.sh` checked in.
- An ADR must record the exit path to Azure or AWS, so a product that takes off can move without a rewrite.
