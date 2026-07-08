package websocket

import (
	"encoding/json"

	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/models"
)

const (
	MessageTypeConnected = "connected"
	MessageTypePing = "ping"
	MessageTypePong = "pong"

	MessageTypeStartPing = "start_ping"
	MessageTypeStopPing  = "stop_ping"

	MessageTypePingResult = "ping_result"
	MessageTypeError      = "error"
)

type Message struct {
	Type    string          `json:"type"`
	Payload json.RawMessage `json:"payload,omitempty"`
	Message string          `json:"message,omitempty"`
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

type PingResultPayload struct {
	Host       string `json:"host"`
	LatencyMS  int64  `json:"latency_ms"`
	Success    bool   `json:"success"`
}