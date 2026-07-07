package websocket

import (
	"encoding/json"
	"net/http"

	"github.com/gorilla/websocket"
)

var upgrader = websocket.Upgrader{

	CheckOrigin: func(r *http.Request) bool {
		return true
	},
}

func HandleConnection(
	w http.ResponseWriter,
	r *http.Request,
) {

	conn, err := upgrader.Upgrade(w, r, nil)

	if err != nil {
		return
	}

	defer conn.Close()

	for {

	_, data, err := conn.ReadMessage()

	if err != nil {
		break
	}

	var msg Message

	if err := json.Unmarshal(data, &msg); err != nil {

		conn.WriteJSON(Message{
			Type:    "error",
			Message: "invalid json",
		})

		continue
	}

	switch msg.Type {

	case "ping":

		conn.WriteJSON(Message{
			Type:    "pong",
			Message: "Server Alive",
		})

	default:

		conn.WriteJSON(Message{
			Type:    "error",
			Message: "Unknown message type",
		})

	}

}
}