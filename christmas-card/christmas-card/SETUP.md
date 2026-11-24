# Publishing your Christmas card

## 1. Put it online
Push these files to GitHub (with `index.html` at the top level), then import the repository in Vercel:
Framework Preset = **Other**, build settings empty, **Deploy**.

## 2. Make the link preview work (WhatsApp, Instagram, etc.)
Open `index.html`, find `https://YOUR-SITE.netlify.app/og.png` and replace `YOUR-SITE.netlify.app`
with your real address (for example `my-card.vercel.app`). Push again.
(`og.png` and `apple-touch-icon.png` must stay next to `index.html`.)

## 3. Short links that carry the photo (free, about 5 minutes)
Without this step your card still works, but the link is long and the photo is not included in it.

1. Make a free project at https://supabase.com
2. Open **SQL Editor**, paste everything from `supabase-setup.sql`, press **Run**.
3. Open **Project Settings -> API**. Copy the **Project URL** and the **anon public** key.
4. In `index.html` find `CARD_CLOUD_URL` and `CARD_CLOUD_KEY` and paste them between the quotes.
5. Push to GitHub. Vercel redeploys on its own.

Now "Share this card" gives a short link like `https://your-site.vercel.app/#id=abc123xyz9`,
with a WhatsApp button and the phone's share sheet.

Never paste the `service_role` key into `index.html`. Only the **anon public** key.
Anyone with a card's link can open that card.
