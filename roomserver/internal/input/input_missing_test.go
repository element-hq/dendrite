package input

import (
	"context"
	"errors"
	"testing"

	"github.com/matrix-org/gomatrixserverlib"
	"github.com/matrix-org/gomatrixserverlib/spec"
)

func TestLookupEventReturnsContextError(t *testing.T) {
	ctx, cancel := context.WithCancel(context.Background())
	cancel()

	req := &missingStateReq{
		servers: []spec.ServerName{"example.org"},
	}

	_, err := req.lookupEvent(ctx, gomatrixserverlib.RoomVersionV10, "", "$event", false)
	if !errors.Is(err, context.Canceled) {
		t.Fatalf("expected context.Canceled, got %v", err)
	}
}
