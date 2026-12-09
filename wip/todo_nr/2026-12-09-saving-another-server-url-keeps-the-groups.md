# Saving another server URL in Settings keeps the groups, and their tokens go to it

- **Noted:** 2026-12-09 — review of #304 (`feat/hosted-default-server`), finding 2
- **Theme:** groups
- **Area:** app
- **Blocks release:** no — to check first; a user switching servers while in a group is rare

#304 made *Use the public server* leave the groups first, after asking, the way *Clear* and a
configuration link to another server do. Typing another URL in Settings → Server and pressing
Save does not: `_saveBackendUrl` (`lib/screens/settings_screen.dart`) calls
`BackendProvider.setBaseUrl` directly, the provider tree hands the new URL to
`GroupProvider.updateBackend`, and — as far as the code reads — every group session then syncs
against the new server with the old server's device tokens. Not verified by a test.

**Fix:** reproduce it with a widget test (`test/widgets/leave_group_unsynced_test.dart` has the
harness: joined on `old.example.com`, save `new.example.com`, assert no request with a group
token reaches the new host), then route a different URL through `_leaveGroupsFirst`.
