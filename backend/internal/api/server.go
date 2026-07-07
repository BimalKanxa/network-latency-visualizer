package api

import (
	"github.com/BimalKanxa/network-latency-visualizer/backend/internal/api/routes"
	"github.com/gin-gonic/gin"
)

func New() *gin.Engine {
	router := gin.Default()

	routes.Register(router)

	return router
}