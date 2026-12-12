LTL PHASE 15 DEPLOYMENT

1. Backup the current GitHub repository and Supabase database.
2. Run phase-15-setup.sql in Supabase SQL Editor after Phase 14.
3. Upload the contents of this project folder to the GitHub repository root and commit.
4. Wait for the Vercel deployment.

Included:
- Five-item fixed mobile bottom navigation.
- Premium landing page; Mistake Notebook moved under Premium.
- Mistake Notebook requires an active membership/all-access entitlement.
- Chat long-press/right-click actions for your own messages: edit, delete, forward.
- Group avatar path loaded for group list and chat header.

Important:
- This is not a live Cashfree integration. The entitlement table is ready for a trusted payment backend.
- Do not manually insert entitlements from the browser. Only a verified payment webhook/backend should grant access.
- Run the Supabase SQL migration before deploying the frontend.
- Test message edit/delete permissions with two normal accounts and test forwarding to a DM and group.
