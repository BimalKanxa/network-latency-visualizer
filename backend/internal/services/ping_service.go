package services

import (
	"context"

	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/models"
	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/ping"
)


type PingService struct {
	engine ping.Engine
}

func NewPingService(engine ping.Engine) *PingService {
	return &PingService{
		engine: engine,
	}
}

func (p *PingService) StartPing(
	request models.PingRequest,
) (ping.Result, error) {

	return p.engine.Ping(request)
}

func (p *PingService) StreamPing(
	ctx context.Context,
	request models.PingRequest,
) <-chan ping.Result {

	return p.engine.Stream(ctx, request)
}