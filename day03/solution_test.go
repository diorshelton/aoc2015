package main

import "testing"

func TestCountHousesTwo(t *testing.T) {

	tests := []struct {
		name  string
		input string
		want  int
	}{
		{
			name:  "case one",
			input: "^v",
			want:  3,
		},
		{
			name:  "case two",
			input: "^>v<",
			want:  3,
		},
		{
			name:  "case three",
			input: "^v^v^v^v^v",
			want:  11,
		},
	}

	for _, tc := range tests {
		id := tc.name + ": " + tc.input
		t.Run(id, func(t *testing.T) {
			got := CountHousesTwo(tc.input)
			want := tc.want

			if got != want {
				t.Fatalf("got %v, want %v", got, want)
			}

		})
	}
}
