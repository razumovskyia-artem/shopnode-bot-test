CREATE TABLE contacts (
  id UUID PRIMARY KEY,
  first_name TEXT,
  last_name TEXT,
  phone TEXT UNIQUE,
  email TEXT UNIQUE,
  city TEXT,
  registered_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE channels (
  id SERIAL PRIMARY KEY,
  name TEXT UNIQUE CHECK (name IN ('telegram','viber','instagram','webchat'))
);

CREATE TABLE contact_channels (
  contact_id UUID REFERENCES contacts(id) ON DELETE CASCADE,
  channel_id INT REFERENCES channels(id),
  external_user_id TEXT,
  linked_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  PRIMARY KEY (contact_id, channel_id, external_user_id)
);

CREATE TABLE chats (
  id UUID PRIMARY KEY,
  contact_id UUID REFERENCES contacts(id),
  channel_id INT REFERENCES channels(id),
  started_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  ended_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE messages (
  id BIGSERIAL PRIMARY KEY,
  chat_id UUID REFERENCES chats(id) ON DELETE CASCADE,
  role TEXT CHECK (role IN ('user','bot','operator')),
  text TEXT,
  ts TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE orders_cache (
  order_id TEXT PRIMARY KEY,
  contact_id UUID REFERENCES contacts(id),
  status TEXT CHECK (status IN ('кошик','сплачено','відправлено','отримано')),
  eta TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE nps_responses (
  id BIGSERIAL PRIMARY KEY,
  chat_id UUID REFERENCES chats(id) ON DELETE SET NULL,
  contact_id UUID REFERENCES contacts(id) ON DELETE SET NULL,
  score INT CHECK (score BETWEEN 0 AND 10),
  comment TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Індекси (ключові)
CREATE INDEX idx_contacts_phone ON contacts (phone);
CREATE INDEX idx_contacts_email ON contacts (email);
CREATE INDEX idx_orders_contact_ts ON orders_cache (contact_id, updated_at DESC);
CREATE INDEX idx_nps_created ON nps_responses (created_at);
CREATE INDEX idx_chats_contact_started ON chats (contact_id, started_at DESC);
