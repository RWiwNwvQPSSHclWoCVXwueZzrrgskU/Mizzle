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

### Music and video

- Mizzle is now the vault only. The music and video players are separate apps, each with
  its own menu bar icon:
  - **[Mizzle Audio](https://github.com/RWiwNwvQPSSHclWoCVXwueZzrrgskU/MizzleAudio)**: the music player, with playlists, equalizer, visualiser and mini player.
  - **[Mizzle Video](https://github.com/RWiwNwvQPSSHclWoCVXwueZzrrgskU/MizzleVideo)**: the video library and player, with VLC support for MKV, AVI, WebM and more.
- Videos stored inside the vault still play in Mizzle, in its own encrypted player.

### Also included

- Encrypted photo albums, notes, a journal, contacts, a wallet and two-factor (TOTP) codes.
- Default vault location: `~/Documents/Mizzle/mizzle.bin` (changeable in the app).

### Install

Download `Mizzle.zip`, unzip, and move `Mizzle.app` to your Applications folder.

### Opening it the first time

The app is ad-hoc signed but not notarized by Apple (that needs a paid developer account), so macOS
warns you the first time you open it. Right-click the app and choose **Open**. If macOS still won't
open it, go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**.

## Building

Requires macOS and the Xcode Command Line Tools (`xcode-select --install`).

```bash
./build_app.sh
```

The script compiles `Mizzle.swift` for both
Apple Silicon and Intel, assembles `Mizzle.app`, signs it ad-hoc (no Apple Developer
account needed), and zips it for sharing.

### Note on the cipher cascade

The Serpent and Twofish implementations are written from scratch (Apple's CryptoKit does
not include them) and verified against the official NESSIE / Twofish test vectors. They are
not constant-time, so the cascade modes are best treated as experimental defense-in-depth.
AES-256-GCM alone remains the recommended default.

### ⚠️ No password recovery

If you forget your password, nothing can be recovered — there is no backdoor and no reset.
Keep it somewhere safe, such as a password manager.

## Licence

Released under the GNU General Public License v3.0. See [LICENSE](LICENSE). This software comes with
no warranty.
