-- ============================================================
-- OutageAlert - Supabase Database Setup
-- Copy-paste this ENTIRE file into Supabase SQL Editor
-- ============================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ── Reports table (user-submitted outage reports) ──────────
CREATE TABLE IF NOT EXISTS reports (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  country_code TEXT,
  website TEXT,
  description TEXT NOT NULL,
  isp TEXT,
  location_lat FLOAT,
  location_lng FLOAT,
  status TEXT DEFAULT 'pending',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ── Subscriptions table (email alert signups) ──────────────
CREATE TABLE IF NOT EXISTS subscriptions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email TEXT UNIQUE NOT NULL,
  alert_countries TEXT[] DEFAULT '{}',
  alert_websites TEXT[] DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ── Outages cache (optional - for storing real outage data) ─
CREATE TABLE IF NOT EXISTS outages_cache (
  id TEXT PRIMARY KEY,
  country_code TEXT,
  service TEXT,
  type TEXT,
  status TEXT,
  confidence INT,
  description TEXT,
  source TEXT[],
  people_affected TEXT,
  start_time TIMESTAMP WITH TIME ZONE,
  end_time TIMESTAMP WITH TIME ZONE,
  alternatives TEXT[],
  raw_data JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Row Level Security (keeps data safe)
ALTER TABLE reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE subscriptions ENABLE ROW LEVEL SECURITY;
ALTER TABLE outages_cache ENABLE ROW LEVEL SECURITY;

-- Allow anyone to INSERT reports and subscriptions (public form)
CREATE POLICY "Allow public insert reports" ON reports FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public insert subscriptions" ON subscriptions FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow upsert subscriptions" ON subscriptions FOR UPDATE WITH CHECK (true);
CREATE POLICY "Allow public read outages" ON outages_cache FOR SELECT USING (true);
CREATE POLICY "Allow public insert outages" ON outages_cache FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update outages" ON outages_cache FOR UPDATE WITH CHECK (true);

-- ── Sample data so dashboard looks populated ───────────────
INSERT INTO outages_cache (id, country_code, type, status, confidence, description, source, people_affected, start_time)
VALUES 
  ('sample-1', 'IRN', 'government', 'ongoing', 92, 'Nationwide internet shutdown', ARRAY['UN News', 'Access Now'], '45M', NOW() - INTERVAL '6 hours'),
  ('sample-2', 'MMR', 'government', 'ongoing', 87, 'Military junta internet curfew', ARRAY['Access Now', 'Netblocks'], '20M', NOW() - INTERVAL '2 days'),
  ('sample-3', 'SYR', 'government', 'ongoing', 88, 'Near-total internet blackout', ARRAY['IODA'], '8M', NOW() - INTERVAL '12 hours')
ON CONFLICT (id) DO NOTHING;

-- ✅ Setup complete! Your database is ready.
