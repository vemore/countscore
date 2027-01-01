# The database export still calls the deprecated `FilePicker.getDirectoryPath()`

- **Noted:** 2027-01-01 — while merging the Dependabot bump to file_picker 13.6.3 (#318)
- **Theme:** dependencies
- **Area:** app
- **Blocks release:** no

`lib/providers/settings_provider.dart` (`exportDatabase`) calls `getDirectoryPath()`,
deprecated since file_picker 13.4 and removed in a future major. The warning is silenced
with an `ignore` so that `flutter analyze` stays clean.

**Fix:** move to `pickDirectory()`, which returns a `content://` Uri on Android, write the
export through it, check export on a device, and remove the `ignore`.
