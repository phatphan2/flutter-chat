-- ============================================================
-- Migration 003: Messages & Attachments
-- ============================================================

CREATE TYPE message_type AS ENUM ('text', 'image', 'file', 'audio', 'video', 'system');
CREATE TYPE message_status AS ENUM ('pending', 'sent', 'delivered', 'read', 'failed');

CREATE TABLE messages (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  conversation_id UUID NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
  sender_id       UUID REFERENCES profiles(id) ON DELETE SET NULL,
  content         TEXT NOT NULL DEFAULT '',
  type            message_type NOT NULL DEFAULT 'text',
  reply_to_id     UUID REFERENCES messages(id) ON DELETE SET NULL,
  is_edited       BOOLEAN DEFAULT FALSE,
  is_deleted      BOOLEAN DEFAULT FALSE,
  metadata        JSONB DEFAULT '{}',   -- Extra data (link preview, etc.)
  created_at      TIMESTAMPTZ DEFAULT NOW(),
  updated_at      TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes quan trọng cho performance chat
CREATE INDEX idx_messages_conversation_id ON messages(conversation_id);
CREATE INDEX idx_messages_sender_id ON messages(sender_id);
CREATE INDEX idx_messages_created_at ON messages(conversation_id, created_at DESC);
CREATE INDEX idx_messages_reply_to ON messages(reply_to_id) WHERE reply_to_id IS NOT NULL;
CREATE INDEX idx_messages_not_deleted ON messages(conversation_id, created_at DESC)
  WHERE is_deleted = FALSE;

-- Full-text search (tiếng Việt + tiếng Anh)
CREATE INDEX idx_messages_fts ON messages
  USING GIN(to_tsvector('simple', content))
  WHERE is_deleted = FALSE;

CREATE TRIGGER update_messages_updated_at
  BEFORE UPDATE ON messages
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Auto-update conversation.updated_at khi có tin nhắn mới
CREATE OR REPLACE FUNCTION update_conversation_on_message()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE conversations
  SET updated_at = NOW()
  WHERE id = NEW.conversation_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER on_message_insert_update_conversation
  AFTER INSERT ON messages
  FOR EACH ROW EXECUTE FUNCTION update_conversation_on_message();

-- ─── Attachments ─────────────────────────────────────────────
CREATE TABLE attachments (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  message_id    UUID NOT NULL REFERENCES messages(id) ON DELETE CASCADE,
  file_name     TEXT NOT NULL,
  file_url      TEXT NOT NULL,
  file_type     TEXT NOT NULL,       -- MIME type
  file_size     BIGINT NOT NULL,     -- bytes
  thumbnail_url TEXT,                -- cho image/video
  width         INTEGER,             -- image dimensions
  height        INTEGER,
  duration_ms   INTEGER,             -- audio/video duration
  created_at    TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_attachments_message_id ON attachments(message_id);

-- ─── Message Reactions ───────────────────────────────────────
CREATE TABLE message_reactions (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  message_id UUID NOT NULL REFERENCES messages(id) ON DELETE CASCADE,
  user_id    UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  emoji      TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW(),

  UNIQUE(message_id, user_id, emoji)  -- 1 user 1 emoji per message
);

CREATE INDEX idx_reactions_message_id ON message_reactions(message_id);
