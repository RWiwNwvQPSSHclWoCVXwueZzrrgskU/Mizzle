## Mizzle Vault 1.2

A private vault for your whole digital life — encrypted on your Mac, and nowhere else. No cloud, no accounts, nothing synced.

### New in 1.2

- **New name.** Mizzle is now **Mizzle Vault**, to go with [Mizzle Audio](https://github.com/RWiwNwvQPSSHclWoCVXwueZzrrgskU/MizzleAudio)
  and [Mizzle Video](https://github.com/RWiwNwvQPSSHclWoCVXwueZzrrgskU/MizzleVideo).
- **About Mizzle Vault,** in the app menu, now says what the app does.
- **Your vault stays where it is,** in `Documents/Mizzle`, and opens with the same password. Your settings carry over,
  and backups and exports made with Mizzle still open.
- **Updating from Mizzle:** quit Mizzle, put Mizzle Vault in your Applications folder, and once your vault has opened
  in it, move the old Mizzle app to the Trash. Leave the `Mizzle` folder in Documents alone: that is your vault.

### New in 1.1

- **Tools sidebar.** Stores, Notes, Journal, Photos, Contacts, Wallet, Vehicles and Bookmarks run down
  the left of the main window and open beside it, not as separate pop-ups. Lock sits at the bottom.
  The Tools menu lists them in the same order.
- **Saves by itself.** Notes, the journal, contacts, the wallet, vehicles and bookmarks save a moment
  after you stop typing, with a small **Saved** tick. No more Save and Done buttons. Anything still
  being typed is saved before the vault locks, including an automatic lock.
- **Resizable.** Every tool grows and shrinks with the window, so it fits a small laptop screen.
- **More in the journal.** Weather, water, steps, caffeine, alcohol, resting heart rate and blood
  pressure, next to hours slept and weight. A small arrow beside Energy shows or hides them all.
  Insights can chart any of them by week or month, and they appear in the review and exports.
- **CSV import makes login entries.** Passwords imported from another password manager become
  entries with the password hidden, instead of plain text in the store.
- **Simpler Settings,** in five tabs: Security, Locking, Backups, Appearance and About.
  Read-only access is now set on the Change password screen, under the second password.
- **Entries.** New entries are named Entry 1, Entry 2 and so on. A button under the store list
  shows or hides the entries list.
- **Clipboard** history sits next to **Clear memory** at the bottom right.
- **Help** updated for all of this, and corrected where it was wrong in 1.0 (quick-lock saves
  unsaved edits first; Recently deleted keeps attachments for 30 days).

### Fixes since 1.0

- **Big backups:** encrypted "everything" exports no longer load each file into memory whole. Big files
  go in 64 MB pieces, and the old 1.5 GB limit per file is gone. A single file over about 4 GB gets a
  clear message instead of a vague error.
- **Saving:** a save that starts while another is running waits its turn instead of being dropped.
  Locking waits for a running save to finish, with "Locking as soon as the save finishes…" on screen.
  If the last changes can't be saved, the lock screen says so.
- **Nothing lost at lock:** anything typed but not yet saved in notes, the journal, contacts, the wallet,
  vehicles or bookmarks, plus pinned clipboard items, is saved before the vault locks.
- **Quick notes:** a quick note that arrives while Notes is open shows up there and is no longer
  overwritten. A damaged quick note is set aside instead of hiding the ones after it.
- **Switching vault files:** Switch file and Create new file wait until a save has finished.
- **Vault copies:** copying a vault checks every copied file is complete.
- **Photos:** exporting with "remove location" leaves out any picture whose location can't be removed,
  instead of exporting it with the location.
- **CSV import:** a stray quote mark no longer swallows the rest of the file, and passwords keep any
  spaces at the start or end.
- **Security check:** with read-only access on, it now warns that the second password alone can read
  the vault, instead of reporting "two passwords" as fully safe.
- **Stability:** fixed a possible crash after deleting a contact, vehicle or wallet item while editing it.
- **Editing:** as in 1.0, the tools wait while a store is being edited, so unsaved store text can't end
  up hidden behind a tool.

### Compatibility

- **Vaults and backup folders** are the same format as 1.0. Each version opens the other's.
- **Encrypted "everything" exports** from 1.1 open in 1.0 only if every file in them is 64 MB or less.
  Exports with a bigger file (a long video, say) need 1.1. 1.1 opens all 1.0 exports.
- **Secure share** bundles from 1.1 need 1.1. 1.1 still opens bundles made by 1.0.
- **Journal:** if 1.0 opens a vault and saves it, it drops the new journal numbers (weather, water,
  steps, drinks, heart rate, blood pressure). Everything else is kept.

### Encryption

- **Three cipher choices, set when a vault is created:**
  - **AES-256-GCM** — the default; fast, hardware-accelerated, no known practical attack.
  - **AES-256 + ChaCha20-Poly1305** — two independent, authenticated ciphers layered together.
  - **AES-256 · Serpent-256 · Twofish-256** — a VeraCrypt-style three-cipher cascade.
- Keys are derived from your password with **PBKDF2-HMAC-SHA256** and a per-vault random salt.
- Every item — the vault body, attachments, thumbnails and photos — is sealed with the
  chosen cipher. The cipher in use is shown in **About Mizzle Vault** and in **Settings**.
- Existing AES-256 vaults are fully backward compatible and open unchanged.

### Security extras

- Optional **second password** and **keyfile** to unlock.
- A hidden **decoy vault** — a separate password opens a different vault, indistinguishable
  from the outside.
- **Read-only unlock** (first password blank + second password).
- Closing the main window **re-locks the vault**.
- **Encrypted backups:** full backup folders plus a single-file encrypted "everything" export.

### Bookmarks

- Quick, encrypted links to the sites you sign in to often.
- A **Links** dropdown opens any saved site in your browser in one click.
- Add, rename, filter, and **drag to reorder**; scales comfortably to 100+ entries.
- Changes save by themselves.

### Music and video

- Mizzle Vault is the vault only. The music and video players are separate apps, each with
  its own menu bar icon:
  - **[Mizzle Audio](https://github.com/RWiwNwvQPSSHclWoCVXwueZzrrgskU/MizzleAudio)**: the music player, with playlists, equalizer, visualiser and mini player.
  - **[Mizzle Video](https://github.com/RWiwNwvQPSSHclWoCVXwueZzrrgskU/MizzleVideo)**: the video library and player, with VLC support for MKV, AVI, WebM and more.
- Videos stored inside the vault still play in Mizzle Vault, in its own encrypted player.

### Quick note

- Jot a note from any app with **⌃⌥⌘N**, without unlocking the vault.
- **Seven colour-coded notes** in one panel — switch with the dots at the top (or ⌘1–⌘7) and keep several going at once.
- Each note is **sealed with a public key** the moment you write it, so it stays encrypted even while the vault is locked, then moves into **Notes** the next time you unlock.

### Also included

- Encrypted photo albums, notes, a journal, contacts, a wallet and two-factor (TOTP) codes.
- Default vault location: `~/Documents/Mizzle/mizzle.bin` (changeable in the app).

### Install

Download `Mizzle.Vault.zip`, unzip, and move `Mizzle Vault.app` to your Applications folder.

### Opening it the first time

The app is ad-hoc signed but not notarized by Apple (that needs a paid developer account), so macOS
warns you the first time you open it. Right-click the app and choose **Open**. If macOS still won't
open it, go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**.

### Note on the cipher cascade

The Serpent and Twofish implementations are written from scratch (Apple's CryptoKit does
not include them) and verified against the official NESSIE / Twofish test vectors. They are
not constant-time, so the cascade modes are best treated as experimental defense-in-depth.
AES-256-GCM alone remains the recommended default.

### ⚠️ No password recovery

If you forget your password, nothing can be recovered — there is no backdoor and no reset.
Keep it somewhere safe, such as a password manager.
