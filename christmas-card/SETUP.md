# Publishing your Christmas card

## 1. Put it online (5 minutes)
1. Go to https://app.netlify.com/drop and drag this whole folder onto the page.
2. Make a free account and claim the site (otherwise it is removed after about an hour).
3. In Site settings you can rename it, e.g. `kelly-christmas.netlify.app`.

## 2. Make the link preview work (WhatsApp, Instagram, etc.)
Open `index.html` in a text editor, find `https://YOUR-SITE.netlify.app/og.png`
and replace `YOUR-SITE.netlify.app` with your real address. Upload the folder again.
(`og.png` and `apple-touch-icon.png` must stay next to `index.html`.)

## 3. Let photos, songs and voice notes travel through the link (free, 5 minutes)
1. Make a free project at https://supabase.com
2. In the project open **SQL Editor**, paste everything from `supabase-setup.sql`, press **Run**.
3. Open **Project Settings -> API**. Copy the **Project URL** and the **anon public** key.
4. In `index.html` find `CARD_CLOUD_URL` and `CARD_CLOUD_KEY` and paste them between the quotes.
5. Upload the folder to Netlify again.

Now "Share this card" uploads the media and gives a short link like
`https://your-site.netlify.app/#id=abc123xyz9`.
Without step 3 the page still works: it shares a code/link that carries the photo and the YouTube song only.

Notes: anyone with a card link can open that card. Song files are limited to 12 MB.
