# Every change from Mizzle 1.0 to 1.1

Made by comparing the 1.0 `Mizzle.swift` in Mizzle-repo with the one in test3, line by line
(about 1,000 changed lines in 182 places). Nothing from 1.0 was removed except what is listed
under "Removed".

## Layout
- New sidebar down the left of the main window: Stores, Notes, Journal, Photos, Contacts, Wallet,
  Vehicles, Bookmarks, with Lock at the bottom. Each tool opens in the main window. While a store is
  being edited the tool buttons are greyed out, as the old buttons were in 1.0.
- The Journal used to open in its own window. It now opens in the main window like the others.
- The row of tool buttons at the top right is gone (they are in the sidebar), and so is the text
  Lock button at the bottom (Lock is in the sidebar).
- The Tools menu lists the sidebar tools in the same order: Notes, Journal, Photos, Contacts,
  Wallet and reminders, then Voice memo, Vehicles, Bookmarks.
- Bottom right of the window: Clear memory, then Clipboard. The Clipboard list opens above it.
- A button at the bottom of the store list, beside + and −, shows or hides the entries column.
  It comes back by itself when an entry is opened from search or a favourite, or after a CSV
  import. The choice is remembered.
- New entries are named Entry 1, Entry 2 and so on (the next number not already used in that
  store). Old entries still called "New entry" show as Entry and their number.
- Tools resize with the window (Notes, Journal, Photos, Bookmarks, Contacts, Wallet, Vehicles).
  Vehicles was fixed at 1100×760, Wallet at 1120×700, Contacts at 860×640, Notes at 820×560.
- Settings is split into tabs: Security (encryption, privacy, Touch ID, decoy), Locking (auto-lock
  and shortcuts), Backups (a button to Backups and restore), Appearance (text, search in pictures,
  menu bar icon) and About (version, encryption, vault location). The window is a little bigger
  (600 wide, up to 720 tall). About Mizzle is no longer a separate button.
- Read-only access moved from Settings to the Change password screen, under the second password.
  It is saved with the new passwords, and turned off if two passwords are switched off. The
  Security check's button for it opens Change password.
- The window title has a small space before "Mizzle", so it sits a little away from the window buttons.

## Journal
- New on the Write tab: Weather (Sunny, Cloudy, Rain, Cold, picked by hand) next to Weight; a row
  with Water (glasses), Steps, Caffeine (drinks) and Alcohol (drinks); a row with Resting heart rate
  (bpm) and Blood pressure (upper / lower, mmHg). Blank means not recorded.
- A small arrow beside Energy shows or hides the hours slept, weight, weather and new rows. It is
  filled in when hidden rows hold something. The choice is remembered.
- Insights: the chart picker is a drop-down, and can chart water, steps, caffeine, alcohol, resting
  heart rate and blood pressure (upper) as well as the ratings, hours slept and weight.
- The new numbers appear in the journal review, its Markdown export and the unencrypted export,
  and the review gives their averages.
- New keys in the vault: water, steps, caffeine, alcohol, weather, restingHeartRate,
  bloodPressureHigh, bloodPressureLow. 1.0 ignores them, and drops them if it saves the vault.

## Help
- Updated for the sidebar, autosave, Settings tabs, read-only access, entries, journal fields and
  Clipboard. New topics: Settings, Sidebar, Vehicles, Bookmarks, Import passwords from CSV.
- Corrected where 1.0 was wrong: quick-lock saves unsaved edits first (it said they were discarded,
  also in the Settings hover text); there is no favourites-only button; Recently deleted keeps
  attachments for 30 days; Mizzle's own video player is the standard macOS one (the VLC features
  are in Mizzle Video). The duplicate Private page topic is gone.

## Saving
- Notes, Journal, Contacts, Wallet, Vehicles and Bookmarks save 1.5 seconds after the last change
  and when you leave them. Each shows "Saving…" then a green "Saved" tick, or
  "Read-only: not saved" in read-only access.
- Anything not yet saved in those tools is saved before the vault locks, including an auto-lock.
- Saves that arrive while another save is running wait and retry, for as long as it takes.
  Before, the journal could drop them and others gave up after about 5 seconds.
- Locking waits for a running save to finish. The window shows "Locking as soon as the save
  finishes…" meanwhile.
- If the last changes can't be saved, the lock screen says "Mizzle locked, but your last changes
  could not be saved."
- Notes: a quick note that arrives while Notes is open appears there and is kept, instead of being
  overwritten when Notes saves.
- Pinned clipboard items are saved together with the other last changes at lock.

## Removed
- Save and Done buttons in Notes, Journal, Contacts, Wallet, Vehicles, Bookmarks and Photos, and
  ⌘S in Notes, Contacts, Wallet and Vehicles (11 shortcuts in all). Not needed with autosave.
- The Autosave checkbox in Notes (autosave is always on).
- The text Lock button and the About Mizzle button at the bottom of the window.

## CSV import
- Recognised rows become login entries (title, user name, hidden password, address, notes) instead
  of plain text in the store. Rows in an unknown layout still go in as text, and the import
  prompt says so.
- A quote mark in the middle of a cell no longer swallows the rest of the file.
- Passwords keep spaces at the start or end.

## Backups and exports
- Encrypted "everything" exports write big files in 64 MB pieces, so memory use stays low.
  New frame kinds 3, 4 and 5 in the MZX3 format. 1.0 can't read exports that use them
  (any file over 64 MB).
- The 1.5 GB per-file limit when reading an export is gone. A file over about 4 GB gives a clear
  "too big for one encrypted backup" message.
- Copying a vault (VaultCopier) checks every copied file is the same size as the original.
- Switch file and Create new file refuse to start while a save is running.

## Sharing
- Secure share bundles are now MZS2, which stores the key-stretching round count. 1.1 still opens
  MZS1 bundles; 1.0 can't open MZS2.

## Quick notes
- A damaged record in the quick-note inbox is set aside (into the ".unreadable" file) instead of
  hiding every quick note after it.

## Photos
- Export with "remove location": a picture whose location can't be removed is left out, not
  exported with its location. The message says how many were left out.

## Security check
- With read-only access on, it warns that the second password alone can read the vault, instead
  of reporting "Two passwords" as good.

## Stability
- Contacts, Vehicles and Wallet no longer risk a crash when an item is deleted while one of its
  fields (including birthday or expiry dates) is still being edited.

## Not changed
- Vault format, encryption, key derivation (600,000 PBKDF2 rounds), Touch ID, decoy vault,
  read-only access, keyfiles, backup folders, disk-image vaults, menu bar, quick lock and quick
  capture shortcuts.
