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

// Temporary service instance.
// Later we'll move this to dependency injection.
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

	// Notify client that connection succeeded
	if err := conn.WriteJSON(Message{
		Type: MessageTypeConnected,
	}); err != nil {
		return
	}

	var cancel context.CancelFunc

	for {

		_, data, err := conn.ReadMessage()
		if err != nil {
			break
		}

		var msg Message

		if err := json.Unmarshal(data, &msg); err != nil {

			conn.WriteJSON(Message{
				Type:    MessageTypeError,
				Message: "Invalid JSON",
			})

			continue
		}

		switch msg.Type {

		case MessageTypePing:

			conn.WriteJSON(Message{
				Type:    MessageTypePong,
				Message: "Server Alive",
			})

		case MessageTypeStartPing:

			// Stop previous monitoring session
			if cancel != nil {
				cancel()
			}

			var payload StartPingPayload

			if err := json.Unmarshal(msg.Payload, &payload); err != nil {

				conn.WriteJSON(Message{
					Type:    MessageTypeError,
					Message: "Invalid payload",
				})

				continue
			}

			ctx, c := context.WithCancel(context.Background())
			cancel = c

			results := pingService.StreamPing(
				ctx,
				payload.ToPingRequest(),
			)

			// Stream ping results back to the client
			go func() {

				for result := range results {

					err := conn.WriteJSON(map[string]any{
						"type": MessageTypePingResult,
						"payload": PingResultPayload{
							Host:      result.Host,
							LatencyMS: result.Latency.Milliseconds(),
							Success:   result.Success,
						},
					})

					if err != nil {
						return
					}
				}

			}()

		case MessageTypeStopPing:

			if cancel != nil {
				cancel()
				cancel = nil
			}

		default:

			conn.WriteJSON(Message{
				Type:    MessageTypeError,
				Message: "Unknown message type",
			})
		}
	}
}