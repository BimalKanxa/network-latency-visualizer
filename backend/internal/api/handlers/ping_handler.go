package handlers

import (
	"net/http"

	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/models"
	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/services"
	"github.com/gin-gonic/gin"
	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/ping"
)

// Temporary service instance.
// Later we'll inject this from main.go using Dependency Injection.
var pingService = services.NewPingService(
	ping.NewLibraryEngine(),
)

func Ping(c *gin.Context) {
	var request models.PingRequest

	// Parse and validate the incoming JSON request
	if err := c.ShouldBindJSON(&request); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{
			"status":  "error",
			"message": "Validation failed",
			"error":   err.Error(),
		})
		return
	}

	// Call the service layer
	result, err := pingService.StartPing(request)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{
			"status":  "error",
			"message": err.Error(),
		})
		return
	}

	// Convert internal model to API response
	c.JSON(http.StatusOK, gin.H{
		"status": "success",
		"data": gin.H{
			"host":       result.Host,
			"latency_ms": result.Latency.Milliseconds(),
			"success":    result.Success,
		},
	})
}