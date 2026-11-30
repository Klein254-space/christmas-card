# 🎄 A Christmas Card for You

A foldable Christmas card you can write, decorate and send as a link. It opens like a real book: drag the cover to turn it. Inside, one page holds your letter, and the other holds an optional photo and an optional YouTube song. Both pages can be decorated.

Plain HTML, CSS and JavaScript. One file, no build step, no dependencies.

![The card opened on desktop](screenshots/open-desktop.png)

<p align="center"><img src="screenshots/open-phone.png" alt="The card opened on a phone" width="280"></p>

## Features

- **Foldable card:** drag or swipe the cover to open and close it, with a 3D page turn. On phones the pages stack and fold open from the top.
- **Write and decorate:** six card colours, three handwriting styles, and decorations for both pages that you can drag (even from one page to the other), resize and rotate, plus your own words as stickers.
- **Optional photo and YouTube song:** add one picture and one song, or neither. Simple on purpose.
- **Opening moment:** a tree you light on the home page, confetti, a message that writes itself out, and *Silent Night* played with soft bells (made in the browser, no audio files).
- **Easy to send:** a short link, a WhatsApp button and the phone's share sheet. "Save as image" exports the open card as a picture.
- **Friendly to everyone:** works with mouse, touch and keyboard, and respects reduced-motion settings.

## Try it

Open `index.html` in a browser. Sharing needs the page to be hosted (see below).

## Put it online

It is a static site, so any static host works.

1. Push these files to a GitHub repository, with `index.html` at the top level.
2. In Vercel choose *Add New → Project*, import the repository, set *Framework Preset* to **Other**, leave build settings empty, and deploy.
3. In `index.html`, find the `og:image` line and set it to your real address so the link preview picture works in WhatsApp and similar apps.

Netlify, GitHub Pages and Cloudflare Pages work the same way.

## How sharing works

| Setup | The link |
|---|---|
| **No setup** | A compressed link of roughly 350 characters with the letter, decorations and YouTube song. The photo is not included. A link that carries a whole letter can't be much shorter than this. |
| **With Supabase** (free) | A short link like `…/#id=abc123xyz9`. The photo is included. |

### Optional: short links that carry the photo

1. Create a free project at [supabase.com](https://supabase.com).
2. Open the SQL editor, paste the contents of `supabase-setup.sql`, and run it. This creates a small `cards` table.
3. In *Project Settings → API*, copy the **Project URL** and the **anon public** key.
4. In `config.js`, paste them into `CARD_CLOUD_URL` and `CARD_CLOUD_KEY`.

> Only use the **anon public** key. Never put the `service_role` key in this file. The anon key is designed to be public, and the policies in `supabase-setup.sql` limit what it can do.

Anyone with a card's link can open that card.

## Customising

Everything lives in `index.html`:

- **Default letters:** the `lines` object near the top of the card script (used when the sender leaves the letter blank).
- **Colours:** the `THEMES` object, plus the `.th-…` classes in the CSS.
- **Music:** the `MEL` array holds the melody as note numbers and lengths. Swap in another public-domain tune.
- **Background:** the embedded image is a base64 string in the `.bg` rule. Replace it with your own photo.

## Files

| File | Purpose |
|---|---|
| `index.html` | The whole app |
| `config.js` | Two optional lines for the Supabase details |
| `og.png` | Picture shown when the link is shared |
| `apple-touch-icon.png` | Home-screen icon |
| `supabase-setup.sql` | One-time database setup (optional) |
| `SETUP.md` | Short publishing checklist |

## Notes

- Embedded YouTube players only work over `https`, not from a local file.
- Browsers only play sound after a tap, so the music starts when the card is opened.
- Silent Night (Franz Gruber, 1818) is in the public domain.

Made with love for Christmas 2026.
