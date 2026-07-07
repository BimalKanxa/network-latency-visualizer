package handlers
import "net/http"

import "github.com/gin-gonic/gin"

func Health(c *gin.Context) {
	c.JSON(http.StatusOK, gin.H{
		"status":  "success",
		"message": "Network Visualizer Backend is running",
		"version": "v1",
	})
}