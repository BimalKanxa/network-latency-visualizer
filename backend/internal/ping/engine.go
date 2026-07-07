package ping

import (
	"context"

	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/models"
)

type Engine interface {
	Ping(request models.PingRequest) (Result, error)

	Stream(
		ctx context.Context,
		request models.PingRequest,
	) <-chan Result
}