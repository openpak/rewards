ALTER TABLE accounts ADD COLUMN wallet_rev bigint NOT NULL DEFAULT 0;
ALTER TABLE missions ADD COLUMN auto_claim boolean NOT NULL DEFAULT false;
-- Preserve the existing amounts and one-time thresholds.
UPDATE missions SET auto_claim=true WHERE metric='splatfests_joined' AND kind='series';
