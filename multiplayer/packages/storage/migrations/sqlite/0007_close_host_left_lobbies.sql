-- The match status a host leaving their lobby sets is renamed from `abandoned` to `closed`, so the
-- word no longer collides with the abandoned-match retention window, which is about running
-- matches. Rows and logged status events written under the old name are renamed with it: a client
-- catching up on a lobby's event log must parse every status in it.
UPDATE `matches` SET `status` = 'closed' WHERE `status` = 'abandoned';--> statement-breakpoint
UPDATE `match_events` SET `payload` = json_set(`payload`, '$.status', 'closed') WHERE `type` = 'match.statusChanged' AND json_extract(`payload`, '$.status') = 'abandoned';
