package store

import (
	"context"
	"strings"
	"testing"
)

func TestDiscordBonus(t *testing.T) {
	s, _ := newStore(t)
	ctx := context.Background()
	hash := strings.Repeat("a", 64)
	paused := true
	if err := s.SetSettings(ctx, "a", nil, &paused); err != nil {
		t.Fatal(err)
	}
	claim := func(acct, sub string) {
		t.Helper()
		if err := s.DiscordLink(ctx, acct, sub); err != nil {
			t.Fatal(err)
		}
	}
	check := func(id string, n int64) {
		t.Helper()
		b, l, err := s.Points(ctx, id)
		if err != nil || b != n || l != n {
			t.Fatal(b, l, err)
		}
	}
	claim("a", hash)
	check("a", 0)
	paused = false
	if err := s.SetSettings(ctx, "a", nil, &paused); err != nil {
		t.Fatal(err)
	}
	ch := make(chan error, 8)
	for i := 0; i < 8; i++ {
		go func() { ch <- s.DiscordLink(ctx, "a", hash) }()
	}
	for i := 0; i < 8; i++ {
		if err := <-ch; err != nil {
			t.Fatal(err)
		}
	}
	claim("a", strings.Repeat("b", 64))
	claim("b", hash)
	check("a", 5)
	check("b", 0)
	if err := s.Purge(ctx, "a"); err != nil {
		t.Fatal(err)
	}
	claim("b", hash)
	check("b", 5)
}
