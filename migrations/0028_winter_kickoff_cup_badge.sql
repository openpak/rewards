-- Seed the Winter Kickoff Cup 2026 participation badge (openpak/prds#587).
-- Staff-granted event badge (price NULL, not purchasable).
INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state)
VALUES (
    'badge-winter-kickoff-2026',
    'badge',
    'Winter Kickoff Cup 2026',
    'Participated in the Winter Kickoff Cup Weekend Cup (December 2026).',
    NULL,
    ARRAY['web', 'app'],
    1,
    'openpak-original',
    'active'
)
ON CONFLICT (id) DO NOTHING;

-- Reuse badge-winter-2026's content-addressed asset_blobs entries as fallback
-- artwork until bespoke cup art is uploaded.
INSERT INTO item_assets (item_id, platform, role, sha256, bytes, content_type)
SELECT 'badge-winter-kickoff-2026', platform, role, sha256, bytes, content_type
FROM item_assets
WHERE item_id = 'badge-winter-2026'
ON CONFLICT (item_id, platform, role) DO NOTHING;
