package ping

import "time"

type Result struct {
	Host      string  `json:"host"`
	Latency time.Duration `json:"latency_ms"`
	Success   bool    `json:"success"`
}