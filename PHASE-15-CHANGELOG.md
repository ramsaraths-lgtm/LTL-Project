# LTL Phase 15

## Included
- Responsive fixed mobile bottom navigation: Home, AI Tutor, Premium, Chat and Profile.
- Mistake Notebook removed from the primary navigation and placed under Premium.
- Mistake Notebook access checks the active entitlement table; non-members see a locked state.
- Premium information page with Mistake Notebook, mock tests, study material and analytics feature cards.
- Chat message long-press / right-click action menu for own messages: Edit, Delete and Forward.
- Message edit/delete calls are restricted to the sender in the UI and supported by Phase 15 RLS policies.
- Forward dialog lists existing direct chats and groups; forwarded text is labeled.

## Supabase setup
Run `phase-15-setup.sql` once after Phase 14. This creates the entitlement table and RLS policies.
Entitlements must only be inserted/updated by a trusted payment backend after verified payment. Do not grant premium by writing from the browser.

## Important
- This phase provides the Premium page and entitlement gate, not a live Cashfree payment flow. Payment integration is a separate phase.
- The current schema does not store a dedicated forwarded-message relation; forwarded content is copied into the destination message with a visible Forwarded prefix.
