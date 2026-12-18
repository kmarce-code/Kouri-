# Kouri

Kouri runs on the official Unsloth Studio image and adds its own pieces on top at
every start: the Kouri name and icon, and the OSINT skills. No custom image to
build or host, nothing to log in to on NOVA.

- `overlay/` — what Kouri adds. `apply.sh` runs at start; it never deletes
  anything and keeps Unsloth's original files in `.unsloth-original/`.
- `compose/kouri.yml` — the ZimaOS install. Runs beside your current Unsloth,
  on port 8890, with its own data folder.

## Install on NOVA (web UI only)

1. In ZimaOS **Files**, make a folder for Kouri (for example
   `/DATA/AppData/kouri/overlay`) and upload the contents of `overlay/` into it
   (unzip `kouri-overlay.zip` there).
2. Open `compose/kouri.yml`, change the three paths marked CHANGE and the password.
3. ZimaOS **App Store › Custom Install › Import**, paste the compose, install.
4. Open `http://NOVA:8890`. Hard-refresh once (Ctrl+Shift+R) so the browser
   picks up the new icon.
5. Follow `overlay/project/` to set up the Haiti Briefs project and daily sweep
   (same steps as Kouri Pack v0.1's SETUP.md, minus importing the skills: they
   are added automatically).

## Undo

Stop and delete the `kouri` app in ZimaOS. Your current Unsloth is untouched.
Delete the Kouri folders if you want the space back.

## Updating Unsloth underneath

The compose uses `unsloth/unsloth:latest`. To take Unsloth's updates, pull the
new image in ZimaOS. Kouri's overlay re-applies itself on the next start.

## How Kouri is built (v0.3+)

- `build/kouri-frontend.patch` holds every change to Unsloth's interface (rename,
  logo, icons). `build/build.sh` re-applies it to the pinned Unsloth release and
  rebuilds `overlay/dist` (not stored in git; it ships in the release zip).
- `overlay/patches/` holds small server-side patches applied at start.
- Pinned Unsloth release: `v0.1.935-beta` (compose and build.sh must match).

## Known limits (v0.3)

- Text inside the app is renamed in all 25 languages; a few developer-facing
  messages and Unsloth's own model names (unsloth/...) still say Unsloth, on purpose.
- Pings appear as "PING:" in the Scheduled results, not phone notifications yet (Pass 2).
