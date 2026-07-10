package main

import (
	"log"
	"os"

	server "github.com/BimalKanxa/network-latency-visualizer/backend/internal/api"
)

func main() {
	router := server.New()

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	log.Printf("🚀 Server starting on :%s", port)

	if err := router.Run(":" + port); err != nil {
		log.Fatal(err)
	}
}