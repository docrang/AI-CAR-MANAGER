-- === INITIAL SCHEMA (PostgreSQL) ===
CREATE TABLE IF NOT EXISTS orgs (
  id BIGSERIAL PRIMARY KEY,
  code TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
  id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES orgs(id),
  name TEXT NOT NULL,
  department TEXT,
  phone_mobile TEXT,
  phone_desk TEXT,
  email TEXT,
  status TEXT NOT NULL CHECK (status IN ('PENDING','ACTIVE','REJECTED')),
  password_hash TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS user_roles (
  user_id BIGINT REFERENCES users(id),
  org_id BIGINT REFERENCES orgs(id),
  role TEXT NOT NULL CHECK (role IN ('USER','ADMIN','SUPERADMIN')),
  PRIMARY KEY (user_id, org_id, role)
);

CREATE TABLE IF NOT EXISTS vehicles (
  id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES orgs(id),
  plate4 TEXT NOT NULL,
  nickname TEXT,
  type TEXT,
  notes TEXT,
  is_active BOOLEAN DEFAULT true
);

CREATE TABLE IF NOT EXISTS recurrences (
  id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES orgs(id),
  pattern TEXT NOT NULL,
  ends_at TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS bookings (
  id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES orgs(id),
  vehicle_id BIGINT NOT NULL REFERENCES vehicles(id),
  requester_id BIGINT NOT NULL REFERENCES users(id),
  start_at TIMESTAMPTZ NOT NULL,
  end_at   TIMESTAMPTZ NOT NULL,
  purpose TEXT,
  status TEXT NOT NULL CHECK (status IN ('REQUESTED','APPROVED','REJECTED','CANCELLED')),
  recurrence_id BIGINT REFERENCES recurrences(id)
);

CREATE EXTENSION IF NOT EXISTS btree_gist;
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint WHERE conname = 'no_overlap'
  ) THEN
    ALTER TABLE bookings
      ADD CONSTRAINT no_overlap
      EXCLUDE USING gist (
        vehicle_id WITH =,
        tstzrange(start_at, end_at) WITH &&
      ) WHERE (status IN ('REQUESTED','APPROVED'));
  END IF;
END $$;

CREATE TABLE IF NOT EXISTS notifications (
  id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  type TEXT NOT NULL,
  title TEXT NOT NULL,
  body TEXT,
  severity TEXT NOT NULL CHECK (severity IN ('LOW','NORMAL','HIGH')),
  is_read BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS user_groups (
  id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES orgs(id),
  name TEXT NOT NULL,
  description TEXT
);

CREATE TABLE IF NOT EXISTS vehicle_groups (
  id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES orgs(id),
  name TEXT NOT NULL,
  description TEXT
);

CREATE TABLE IF NOT EXISTS user_group_members (
  user_group_id BIGINT REFERENCES user_groups(id),
  user_id BIGINT REFERENCES users(id),
  PRIMARY KEY (user_group_id, user_id)
);

CREATE TABLE IF NOT EXISTS vehicle_group_members (
  vehicle_group_id BIGINT REFERENCES vehicle_groups(id),
  vehicle_id BIGINT REFERENCES vehicles(id),
  PRIMARY KEY (vehicle_group_id, vehicle_id)
);

CREATE TABLE IF NOT EXISTS access_policies (
  id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES orgs(id),
  user_group_id BIGINT NOT NULL REFERENCES user_groups(id),
  vehicle_group_id BIGINT NOT NULL REFERENCES vehicle_groups(id),
  rule TEXT NOT NULL CHECK (rule IN ('ALLOW','DENY'))
);
