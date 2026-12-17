package api

import (
	"crypto/hmac"
	"crypto/sha256"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"strconv"
	"time"

	"github.com/openpak/rewards/internal/store"
)

func (s *Server) claimsEnabled() bool {
	k := s.ClaimKey
	return len(k) >= 32 && k != s.SummaryKey && k != s.AdminKey && k != s.InternalKey && k != s.EventsKey
}

// The DM never carries a mission ID, account selector, or payout value as
// an instruction. Authenticate the full offer including its exact period.
func (s *Server) claimCode(id string, m store.MissionStatus, at int64) string {
	mac := hmac.New(sha256.New, []byte(s.ClaimKey))
	_ = json.NewEncoder(mac).Encode([]any{"companion-claim-v1", id, m.Mission, m.Period, at})
	return fmt.Sprintf("%08x%x", at, mac.Sum(nil)[:12])
}

func (s *Server) companionClaim(w http.ResponseWriter, r *http.Request) {
	ids := r.Header.Values("X-OpenPak-Account")
	var in struct {
		Code string `json:"code"`
	}
	dec := json.NewDecoder(http.MaxBytesReader(w, r.Body, 256))
	dec.DisallowUnknownFields()
	if len(ids) != 1 || !idRe.MatchString(ids[0]) || r.URL.RawQuery != "" || dec.Decode(&in) != nil || dec.Decode(&struct{}{}) != io.EOF || len(in.Code) != 32 {
		msg(w, 400, "expected one account and confirmation")
		return
	}
	id := ids[0]
	if !s.allow("claim:" + id) {
		msg(w, 429, "try again later")
		return
	}
	at, err := strconv.ParseInt(in.Code[:8], 16, 64)
	age := s.Store.Now().Unix() - at
	if err != nil || age < 0 || age >= 300 {
		msg(w, 409, "refresh missions")
		return
	}
	ms, err := s.Store.MyMissions(r.Context(), id)
	if err != nil {
		fail(w, err)
		return
	}
	for _, m := range ms {
		if !m.Claimable || m.Locked || m.Claimed || !hmac.Equal([]byte(in.Code), []byte(s.claimCode(id, m, at))) {
			continue
		}
		res, err := s.Store.ClaimOffered(r.Context(), id, m, time.Unix(at+300, 0))
		if err != nil {
			fail(w, err)
			return
		}
		if res.Item != "" {
			s.badgeEarned(id, res.Item, "m"+res.MissionID+":"+res.Period)
		}
		out(w, 200, map[string]any{"account_id": id, "points": res.Points, "item_granted": res.Item != "", "balance": res.Balance})
		return
	}
	msg(w, 409, "refresh missions")
}
