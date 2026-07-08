package websocket

import (
	"context"
	"encoding/json"
	"net/http"

	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/ping"
	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/services"
	"github.com/gorilla/websocket"
)

var upgrader = websocket.Upgrader{
	CheckOrigin: func(r *http.Request) bool {
		return true
	},
}

// Temporary.
// Later we'll inject this from main.go.
var pingService = services.NewPingService(
	ping.NewLibraryEngine(),
)

func HandleConnection(
	w http.ResponseWriter,
	r *http.Request,
) {

	conn, err := upgrader.Upgrade(w, r, nil)
	if err != nil {
		return
	}
	defer conn.Close()

	conn.WriteJSON(map[string]any{
		"type": MessageTypeConnected,
	})

	var cancel context.CancelFunc

	for {

		_, data, err := conn.ReadMessage()
		if err != nil {
			break
		}

		var msg Message

		if err := json.Unmarshal(data, &msg); err != nil {

			conn.WriteJSON(map[string]any{
				"type":    MessageTypeError,
				"message": "Invalid JSON",
			})

			continue
		}

		switch msg.Type {

		case MessageTypePing:

			conn.WriteJSON(map[string]any{
				"type":    MessageTypePong,
				"message": "Server Alive",
			})

		case MessageTypeStartPing:

			if cancel != nil {
				cancel()
			}

			var payload StartPingPayload

			if err := json.Unmarshal(msg.Payload, &payload); err != nil {

				conn.WriteJSON(map[string]any{
					"type":    MessageTypeError,
					"message": "Invalid payload",
				})

				continue
			}

			ctx, c := context.WithCancel(context.Background())
			cancel = c

			results := pingService.StreamPing(
				ctx,
				payload.ToPingRequest(),
			)

			go func() {

				for result := range results {

					conn.WriteJSON(map[string]any{
						"type": MessageTypePingResult,
						"payload": PingResultPayload{
							Host:      result.Host,
							LatencyMS: result.Latency.Milliseconds(),
							Success:   result.Success,
						},
					})

				}

			}()

		case MessageTypeStopPing:

			if cancel != nil {
				cancel()
			}

		default:

			conn.WriteJSON(map[string]any{
				"type":    MessageTypeError,
				"message": "Unknown message type",
			})
		}
	}
}