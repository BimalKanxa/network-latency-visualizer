package main

import (
	"log"

	server "github.com/BimalKanxa/network-latency-visualizer/backend/internal/api"
)

func main() {
	router := server.New()

	log.Println("🚀 Server starting on :8080")

	if err := router.Run(":8080"); err != nil {
		log.Fatal(err)
	}
}