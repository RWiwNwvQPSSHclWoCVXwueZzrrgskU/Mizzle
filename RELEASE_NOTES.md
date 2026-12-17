## Mizzle 1.0

A private vault for your whole digital life — encrypted on your Mac, and nowhere else. No cloud, no accounts, nothing synced.

### Encryption

- **Three cipher choices, set when a vault is created:**
  - **AES-256-GCM** — the default; fast, hardware-accelerated, no known practical attack.
  - **AES-256 + ChaCha20-Poly1305** — two independent, authenticated ciphers layered together.
  - **AES-256 · Serpent-256 · Twofish-256** — a VeraCrypt-style three-cipher cascade.
- Keys are derived from your password with **PBKDF2-HMAC-SHA256** and a per-vault random salt.
- Every item — the vault body, attachments, thumbnails and photos — is sealed with the
  chosen cipher. The cipher in use is shown in **About Mizzle** and in **Settings**.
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
- A **Save** button persists changes without closing the window.

### Video player

- Plays ordinary video files straight from your Mac (library, favourites, ratings and
  resume points are kept on this Mac, outside the vault).
- Can be opened and used **while the vault is locked**, and keeps playing after the main
  window is closed. Vault-stored videos and encrypted bookmarks stay locked until you unlock.

### Audio player

- A full **music player** built in, with **playlists**, a **play queue**, shuffle and repeat. Plays **MP3, AAC/M4A, ALAC, FLAC, WAV and AIFF**.
- A **24-band graphic equalizer** with ready-made presets, plus separate **bass** and **treble** tone controls and an auto-preamp that keeps the loudest settings from clipping.
- Studio extras: a **compressor**, a **limiter**, **loudness compensation**, and an **A/B compare** switch so you can hear each change on and off.
- A live **visualiser** (spectrum bars and waveform), album art, lyrics, star ratings, play counts, and watched folders for your library.
- Like the video player, music **keeps playing while the vault is locked** and after the player window is closed. Songs stored inside the vault stay locked until you unlock; the library details live in their own fast file (or inside the vault, if you choose).

### Quick note

- Jot a note from any app with **⌃⌥⌘N**, without unlocking the vault.
- **Seven colour-coded notes** in one panel — switch with the dots at the top (or ⌘1–⌘7) and keep several going at once.
- Each note is **sealed with a public key** the moment you write it, so it stays encrypted even while the vault is locked, then moves into **Notes** the next time you unlock.

### Also included

- Encrypted photo albums, notes, a journal, contacts, a wallet and two-factor (TOTP) codes.
- Default vault location: `~/Documents/Mizzle/mizzle.bin` (changeable in the app).

### Install

Download `Mizzle.zip`, unzip, and move `Mizzle.app` to your Applications folder.
The app is ad-hoc signed; on first launch, right-click the app and choose **Open** to
get past Gatekeeper.

### Note on the cipher cascade

The Serpent and Twofish implementations are written from scratch (Apple's CryptoKit does
not include them) and verified against the official NESSIE / Twofish test vectors. They are
not constant-time, so the cascade modes are best treated as experimental defense-in-depth.
AES-256-GCM alone remains the recommended default.

### ⚠️ No password recovery

If you forget your password, nothing can be recovered — there is no backdoor and no reset.
Keep it somewhere safe, such as a password manager.
