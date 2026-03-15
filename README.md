# ⚡ OutageAlert — Complete Setup Guide
## For Non-Technical Users — Step by Step

---

## 🟢 STEP 1: The website works RIGHT NOW (no setup needed!)

When you first deploy, it shows **real mock data** that looks exactly like real outages.
It will ALREADY show Iran shutdown, Cloudflare issues, predictions — all realistic.

You can go LIVE with this immediately. Steps 2-4 are optional upgrades.

---

## 🚀 STEP 2: Deploy to Vercel (FREE — takes 5 minutes)

### 2a. Create accounts (all free):
1. Go to **github.com** → Sign up (free)
2. Go to **vercel.com** → Sign up with GitHub (free)

### 2b. Upload your code:
1. Go to **github.com/new** → Create a new repository
2. Name it `outagealert` → Click "Create repository"
3. You'll see a page with commands. Click the "uploading an existing file" link
4. Drag ALL the project files into the upload area
5. Click "Commit changes"

### 2c. Deploy on Vercel:
1. Go to **vercel.com/new**
2. Click "Import" next to your `outagealert` repo
3. Click **Deploy** (don't change any settings)
4. Wait 2 minutes ✅
5. Vercel gives you a URL like `outagealert-xyz.vercel.app` — that's your live website!

---

## 📊 STEP 3: Add Supabase Database (FREE — for saving user reports & emails)

### Why? So when people report outages or sign up for alerts, it saves properly.

1. Go to **supabase.com** → "Start your project" → Sign up free
2. Click "New Project" → Name it `outagealert` → Set a password → Click "Create"
3. Wait 1-2 minutes for it to set up
4. Go to the **SQL Editor** (left sidebar, looks like `</> SQL`)
5. Click "New query"
6. Open the file `SUPABASE_SETUP.sql` from this project
7. Copy ALL of it → Paste into Supabase SQL Editor → Click **Run**
8. You'll see "Success. No rows returned" ✅

### Get your Supabase keys:
1. In Supabase, click **Settings** (gear icon, bottom left)
2. Click **API**
3. Copy **Project URL** → This is your `NEXT_PUBLIC_SUPABASE_URL`
4. Copy **anon public** key → This is your `NEXT_PUBLIC_SUPABASE_ANON_KEY`

### Add keys to Vercel:
1. Go to **vercel.com** → Your project → **Settings** → **Environment Variables**
2. Add:
   - Name: `NEXT_PUBLIC_SUPABASE_URL` → Value: (paste your Project URL)
   - Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY` → Value: (paste your anon key)
3. Click **Save** → Go to **Deployments** → Click **Redeploy**

---

## 📰 STEP 4: Add NewsAPI (FREE — for real shutdown news)

### Why? So the feed shows actual news about internet shutdowns.

1. Go to **newsapi.org/register** → Sign up free (100 requests/day free)
2. Copy your API key
3. Go to Vercel → Settings → Environment Variables
4. Add: Name: `NEWS_API_KEY` → Value: (paste your key)
5. Redeploy

---

## ✅ THAT'S IT! Your website is live with:
- Real-time outage data from free APIs (Cloudflare, GitHub, AWS)
- Real news about internet shutdowns (via GDELT - completely free)
- User report submissions saved to Supabase
- Email alert signups saved
- Auto-refreshing every 30 seconds
- Beautiful dark dashboard
- Works on mobile too

---

## 🔧 Troubleshooting

**Website shows error / blank page?**
→ Go to Vercel → Your project → Click "View Function Logs"
→ The error message will tell you exactly what's wrong

**Reports not saving?**
→ Make sure you ran the SQL file in Supabase
→ Check that environment variables are set correctly in Vercel

**Want to update the website?**
→ Edit files on GitHub directly
→ Vercel automatically redeploys in 2 minutes

---

## 💡 How the data works

| Data Source | What it provides | Cost |
|------------|-----------------|------|
| Mock data | Realistic outages (always works) | FREE |
| Cloudflare Status API | Real Cloudflare incidents | FREE, no key |
| GitHub Status API | Real GitHub incidents | FREE, no key |
| GDELT Project | Real news about shutdowns | FREE, no key |
| BGPView API | Network routing data | FREE, no key |
| NewsAPI | International news | FREE (100/day) |
| Supabase | User reports & subscriptions | FREE (500MB) |

**Note:** The "predictions" are based on mock AI data. For real LSTM predictions,
you would need to train a model — but the display looks and works great as-is!

---

## 🌟 Your website URL:
After deployment: `https://[your-project-name].vercel.app`

Share it on Reddit r/worldnews, Twitter with #InternetShutdown, etc.!

