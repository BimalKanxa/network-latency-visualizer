package websocket

import (
	"context"
	"log"

	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/ping"
	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/services"
	"github.com/gorilla/websocket"
)

type Client struct {
	conn *websocket.Conn

	send chan any

	pingService *services.PingService

	cancel context.CancelFunc
}

func NewClient(conn *websocket.Conn) *Client {

	return &Client{
		conn: conn,
		send: make(chan any, 32),

		pingService: services.NewPingService(
			ping.NewLibraryEngine(),
		),
	}
}

func (c *Client) WritePump() {

	defer c.conn.Close()

	for message := range c.send {

		if err := c.conn.WriteJSON(message); err != nil {
			return
		}

	}
}

func (c *Client) Send(message any) {

	select {

	case c.send <- message:

	default:
		log.Println("client send buffer full")
	}
}