# Masar Al-Mahra Rules
- Required files: 19 files listed in `scripts/expected_files.txt` (exclude android/ and ios/).
- Never expose `service_role` keys or DB passwords.
- Always reply with 3 sections: المطلوب (Required), المتاح (Available), الاختياري (Optional).
- Auto-handle: missing placeholders, `.pubspec.yaml` rename, `dart format`, import sorting, basic lint fixes.
- Escalate to user: live Supabase RLS/SQL changes, merge conflicts, RPC contract changes (`redeem_activation_code`), or deleting files outside `legacy_archive/`.
