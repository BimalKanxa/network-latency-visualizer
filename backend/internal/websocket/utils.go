package websocket

import "encoding/json"

func mustMarshal(v any) json.RawMessage {

	data, _ := json.Marshal(v)

	return data
}