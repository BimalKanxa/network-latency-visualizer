package ping

import (
	"context"
	"time"

	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/models"
	goping "github.com/go-ping/ping"
)

type LibraryEngine struct{}

func NewLibraryEngine() *LibraryEngine {
	return &LibraryEngine{}
}

func (l *LibraryEngine) Ping(request models.PingRequest) (Result, error) {

	pinger, err := goping.NewPinger(request.Host)
	if err != nil {
		return Result{}, err
	}

	pinger.Count = 1
	pinger.Timeout = 3 * time.Second

	if err := pinger.Run(); err != nil {
		return Result{}, err
	}

	stats := pinger.Statistics()

	return Result{
		Host:    request.Host,
		Latency: stats.AvgRtt,
		Success: stats.PacketsRecv > 0,
	}, nil
}

func (l *LibraryEngine) Stream(
	ctx context.Context,
	request models.PingRequest,
) <-chan Result {

	results := make(chan Result)

	go func() {

		defer close(results)

		ticker := time.NewTicker(
			time.Duration(request.Interval) * time.Millisecond,
		)

		defer ticker.Stop()

		for {

			select {

			case <-ctx.Done():
				return

			case <-ticker.C:

				result, err := l.Ping(request)

				if err == nil {
					results <- result
				}

			}

		}

	}()

	return results
}