CREATE TABLE discord_link_bonuses (
    account_id TEXT PRIMARY KEY REFERENCES accounts(account_id) ON DELETE CASCADE,
    subject_hash TEXT NOT NULL UNIQUE CHECK (subject_hash ~ '^[0-9a-f]{64}$')
);
