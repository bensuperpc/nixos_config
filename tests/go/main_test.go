package main

import "testing"

func TestAdd(t *testing.T) {
	if got := add(2, 2); got != 4 {
		t.Fatalf("expected 4, got %d", got)
	}
}
