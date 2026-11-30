# Publishing your Christmas card

## 1. Put it online
Push these files to GitHub (with `index.html` at the top level), then import the repository in Vercel:
Framework Preset = **Other**, build settings empty, **Deploy**.

## 2. Make the link preview work (WhatsApp, Instagram, etc.)
This build already points to `https://christmas-card-self.vercel.app/og.png`. If you use a different address,
open `index.html`, find `og:image`, and change the address there. Keep `og.png` and `apple-touch-icon.png` next to `index.html`.

## 3. Short links that carry the photo (free, about 5 minutes)
Without this step your card still works, but the link is long and the photo is not included in it.

1. Make a free project at https://supabase.com
2. Open **SQL Editor**, paste everything from `supabase-setup.sql`, press **Run**.
3. Open **Project Settings -> API**. Copy the **Project URL** and the **anon public** key.
4. Open the small file `config.js` and paste them between the quotes (on GitHub: click `config.js`, then the pencil icon, edit, **Commit changes**).
5. Push to GitHub. Vercel redeploys on its own.

Now "Share this card" gives a short link like `https://your-site.vercel.app/#id=abc123xyz9`,
with a WhatsApp button and the phone's share sheet.

Never paste the `service_role` key into `index.html`. Only the **anon public** key.
Anyone with a card's link can open that card.
