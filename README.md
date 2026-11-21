# 🎄 A Christmas Card for You

A foldable Christmas card you can write, decorate and send as a link. It opens like a real book: drag the cover to turn it, and inside is a letter on one page and a photo, a voice note, a song and a small virtual gift on the other.

Built with plain HTML, CSS and JavaScript. One file, no build step, no dependencies.

![The card opened on desktop](screenshots/open-desktop.png)

<p align="center"><img src="screenshots/open-phone.png" alt="The card opened on a phone" width="280"></p>

## Features

- **Foldable card:** drag or swipe the cover to open and close it, with a 3D page turn. On phones the pages stack and fold open from the top.
- **Write and decorate:** six card colours, three handwriting styles, and decorations you can drag, resize and rotate. You can also add your own words as stickers.
- **Photo, voice note and music:** add a photo, record a voice note, paste a YouTube link or choose a song file.
- **Virtual gift ideas:** pick who the card is for and the page suggests small gifts, like a coupon, a playlist or a promise.
- **Opening moment:** a tree you light on the home page, confetti, a message that writes itself out, and *Silent Night* played with soft bells (made in the browser, no audio files).
- **Share:** each card gets its own link, and "Save as image" exports the open card as a picture.
- **Friendly to everyone:** works with a mouse, touch and keyboard, and respects reduced-motion settings.

## Try it

Open `index.html` in a browser. That's all. (Link sharing needs the page to be hosted, see below.)

## Put it online

It is a static site, so any static host works.

**GitHub + Vercel**
1. Push these files to a GitHub repository, with `index.html` at the top level.
2. In Vercel choose *Add New → Project*, import the repository, set *Framework Preset* to **Other**, leave build settings empty, and deploy.
3. In `index.html`, replace `YOUR-SITE.netlify.app` with your real address so the link preview picture works in WhatsApp and similar apps.

Netlify Drop, GitHub Pages and Cloudflare Pages work the same way.

## How sharing works

| Setup | What travels in the link |
|---|---|
| **No setup** | The letter, decorations, photo, YouTube song and gift. Shared as `…/#c=<code>`. |
| **With Supabase** (free) | Everything above plus voice notes and song files. Shared as a short link `…/#id=<id>`. |

### Optional: turn on voice notes and song files

1. Create a free project at [supabase.com](https://supabase.com).
2. Open the SQL editor, paste the contents of `supabase-setup.sql`, and run it. This creates a `cards` table and a public `media` bucket.
3. In *Project Settings → API*, copy the **Project URL** and the **anon public** key.
4. In `index.html`, paste them into `CARD_CLOUD_URL` and `CARD_CLOUD_KEY`.

> Only use the **anon public** key. Never put the `service_role` key in this file. The anon key is designed to be public, and the policies in `supabase-setup.sql` limit what it can do.

Anyone with a card's link can open that card. Song files are limited to 12 MB.

## Customising

Everything lives in `index.html`:

- **Messages and gift ideas:** the `lines` and `IDEAS` objects near the top of the card script.
- **Colours:** the `THEMES` object, plus the `.th-…` classes in the CSS.
- **Music:** the `MEL` array holds the melody as note numbers and lengths. Swap it for another tune in the public domain.
- **Background:** the embedded image is a base64 string in the `.bg` rule. Replace it with your own photo.

## Files

| File | Purpose |
|---|---|
| `index.html` | The whole app |
| `og.png` | Picture shown when the link is shared |
| `apple-touch-icon.png` | Home-screen icon |
| `supabase-setup.sql` | One-time database setup (optional) |
| `SETUP.md` | Short publishing checklist |

## Notes

- Embedded YouTube players only work when the page is served over `https`, not from a local file.
- Browsers only play sound after a tap, so the music starts when the card is opened.
- Silent Night (Franz Gruber, 1818) is in the public domain.

Made with love for Christmas 2026.
