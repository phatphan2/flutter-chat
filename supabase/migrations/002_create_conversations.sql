-- ============================================================
-- Migration 002: Conversations & Members
-- ============================================================

CREATE TYPE conversation_type AS ENUM ('direct', 'group');

CREATE TABLE conversations (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  type        conversation_type NOT NULL DEFAULT 'direct',
  name        TEXT,                      -- NULL cho direct chat
  avatar_url  TEXT,
  description TEXT DEFAULT '',
  created_by  UUID REFERENCES profiles(id) ON DELETE SET NULL,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_conversations_type ON conversations(type);
CREATE INDEX idx_conversations_created_by ON conversations(created_by);
CREATE INDEX idx_conversations_updated_at ON conversations(updated_at DESC);

CREATE TRIGGER update_conversations_updated_at
  BEFORE UPDATE ON conversations
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ─── Conversation Members ────────────────────────────────────
CREATE TYPE member_role AS ENUM ('admin', 'member');

CREATE TABLE conversation_members (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  conversation_id UUID NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
  user_id         UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  role            member_role NOT NULL DEFAULT 'member',
  joined_at       TIMESTAMPTZ DEFAULT NOW(),
  last_read_at    TIMESTAMPTZ DEFAULT NOW(),  -- Cho unread count
  is_muted        BOOLEAN DEFAULT FALSE,
  is_pinned       BOOLEAN DEFAULT FALSE,

  UNIQUE(conversation_id, user_id)  -- Một user không thể join 2 lần
);

CREATE INDEX idx_conv_members_user_id ON conversation_members(user_id);
CREATE INDEX idx_conv_members_conversation_id ON conversation_members(conversation_id);

-- ─── Push Tokens ─────────────────────────────────────────────
CREATE TYPE platform_type AS ENUM ('android', 'windows', 'ios', 'macos');

CREATE TABLE push_tokens (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id    UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  token      TEXT NOT NULL,
  platform   platform_type NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  UNIQUE(user_id, platform)
);

CREATE INDEX idx_push_tokens_user_id ON push_tokens(user_id);

CREATE TRIGGER update_push_tokens_updated_at
  BEFORE UPDATE ON push_tokens
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
