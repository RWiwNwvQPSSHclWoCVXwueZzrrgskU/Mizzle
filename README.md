# Mizzle

A local, encrypted vault app for macOS. Your text, logins, photos, notes, bookmarks,
videos and music stay encrypted on your own Mac — nothing leaves the machine.

## Features

- **One password unlocks everything.** Stores, logins, photos, notes, a journal,
  contacts, a wallet, bookmarks, a video player and a music player — all kept encrypted.
- **Choice of encryption** (set when a vault is created):
  - **AES-256-GCM** (default)
  - **AES-256 + ChaCha20-Poly1305** — two independent, authenticated ciphers
  - **AES-256 · Serpent-256 · Twofish-256** — a VeraCrypt-style three-cipher cascade
- **Key derivation:** PBKDF2-HMAC-SHA256 with a per-vault random salt.
- **Extra protection:** optional second password, keyfile, a hidden **decoy vault**,
  and read-only unlock.
- **Bookmarks:** quick encrypted links to the sites you sign in to, openable in your browser.
- **Video player:** plays local files (library/favourites/ratings kept on this Mac, outside
  the vault) and can be used while the vault is locked; vault-stored videos and notes stay encrypted.
- **Backups:** full encrypted backup folders, plus a single-file encrypted "everything" export.

## Building

Requires macOS and the Xcode Command Line Tools (`xcode-select --install`).

```bash
./build_app.sh
```

The script downloads VLCKit automatically (one time), compiles `Mizzle.swift` for both
Apple Silicon and Intel, assembles `Mizzle.app`, signs it ad-hoc (no Apple Developer
account needed), and zips it for sharing.

## Default vault location

`~/Documents/Mizzle/mizzle.bin` (you can choose another location in the app).

## Note on the cipher cascade

The Serpent and Twofish implementations are written from scratch (Apple's CryptoKit does
not provide them) and verified against the official NESSIE / Twofish test vectors. They are
not constant-time, so the cascade modes are best treated as experimental defense-in-depth;
AES-256-GCM alone has no known practical attack and remains the recommended default.

## ⚠️ If you forget your password

Nothing can be recovered. There is no backdoor and no reset. Keep your password somewhere
safe, such as a password manager.
