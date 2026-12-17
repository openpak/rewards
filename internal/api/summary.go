package api

import "net/http"

// The trusted website resolves the linked account. Keep identifiers out
// of request URLs and never return the ledger, inventory or staff flags.
func (s *Server) summary(w http.ResponseWriter, r *http.Request) {
	ids := r.Header.Values("X-OpenPak-Account")
	if len(ids) != 1 || !idRe.MatchString(ids[0]) || r.URL.RawQuery != "" {
		msg(w, 400, "expected one account")
		return
	}
	id := ids[0]
	if !s.allow("summary:" + id) {
		msg(w, 429, "try again later")
		return
	}
	ctx := r.Context()
	balance, lifetime, err := s.Store.Points(ctx, id)
	if err != nil {
		fail(w, err)
		return
	}
	daily, err := s.Store.Today(ctx, id)
	if err != nil {
		fail(w, err)
		return
	}
	missions, err := s.Store.MyMissions(ctx, id)
	if err != nil {
		fail(w, err)
		return
	}
	rows := make([]map[string]any, 0, len(missions))
	for _, m := range missions {
		row := map[string]any{"title": m.Title, "period": m.Period, "target": m.Target, "progress": m.Progress, "reward_points": m.RewardPoints, "claimed": m.Claimed, "claimable": m.Claimable, "locked": m.Locked}
		if s.claimsEnabled() && m.Claimable && !m.Claimed && !m.Locked {
			row["claim_code"] = s.claimCode(id, m, s.Store.Now().Unix())
			row["includes_item"] = m.RewardItem != nil
		}
		rows = append(rows, row)
	}
	out(w, 200, map[string]any{"account_id": id, "balance": balance, "lifetime_earned": lifetime, "play_points": daily.PlayPoints, "play_cap": daily.PlayCap, "missions": rows})
}
