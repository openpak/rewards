-- Optional conversion of verified, incremental game awards. Never infer income from balance reads.
ALTER TABLE metrics ADD COLUMN points_per_unit integer NOT NULL DEFAULT 0
 CHECK (points_per_unit BETWEEN 0 AND 1000 AND
        (points_per_unit=0 OR (mode='sum' AND NOT require_friend AND daily_cap<=1000/NULLIF(points_per_unit,0))));
-- Review held observations at the recorded rate, even after a rate change.
ALTER TABLE events ADD COLUMN award integer NOT NULL DEFAULT 0 CHECK (award BETWEEN 0 AND 1000);
