package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestRiskOfRainReturnsRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0051_risk_of_rain_returns_rewards.sql")
	if err != nil {
		t.Fatalf("read 0051_risk_of_rain_returns_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"rorr_quickplay_sessions",
		"rorr_friends_sessions",
		"rorr_squad_sessions",
		"badge-rorr-monsoon-veteran",
		"title-rorr-contact-light",
		"title-rorr-petrichor-wanderer",
		"title-rorr-providence-challenger",
		"rorr-sessions-5",
		"rorr-sessions-25",
		"rorr-quickplay-first",
		"rorr-quickplay-10",
		"rorr-friends-first",
		"rorr-friends-10",
		"rorr-squad-first",
		"rorr-squad-5",
		"3300",
		"3307",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
