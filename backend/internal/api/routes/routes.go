package routes

import (
	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/api/handlers"
	ws "github.com/BimalKanxa/network-latency-visualizer/backend/internal/websocket"
	"github.com/gin-gonic/gin"
)

func Register(router *gin.Engine) {
	router.GET("/health", handlers.Health)
	router.POST("/api/v1/ping", handlers.Ping)
	router.GET("/ws", func(c *gin.Context) {
	ws.HandleConnection(c.Writer, c.Request)
	})

	router.GET("/", func(c *gin.Context) {
	c.JSON(200, gin.H{
		"status": "ok",
		"service": "PingWatch Backend",
		"version": "1.0.0",
	})
})
	
}