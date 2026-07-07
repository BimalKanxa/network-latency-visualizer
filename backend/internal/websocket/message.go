package websocket

import "github.com/BimalKanxa/network-latency-visualizer/backend/internal/models"

type Message struct {
	Type    string      `json:"type"`
	Payload interface{} `json:"payload,omitempty"`
	Message string      `json:"message,omitempty"`
}

type StartPingPayload struct {
	Host     string `json:"host"`
	Interval int    `json:"interval"`
	Count    int    `json:"count"`
}

func (p StartPingPayload) ToPingRequest() models.PingRequest {
	return models.PingRequest{
		Host:     p.Host,
		Interval: p.Interval,
		Count:    p.Count,
	}
}