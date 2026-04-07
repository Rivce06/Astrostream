package main

import (
	"encoding/json"
	"fmt"
	"log"
	"net/http"
	"os"
)

type NotificationRequest struct {
	Message string `json:"message"`
	Event   string `json:"event"`
}

func main() {
	http.HandleFunc("/notify", notifyHandler)
	http.HandleFunc("/health", healthHandler)

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	fmt.Printf("Notification service listening on port %s\n", port)
	log.Fatal(http.ListenAndServe(":"+port, nil))
}

func notifyHandler(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	var req NotificationRequest
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		http.Error(w, "Bad request", http.StatusBadRequest)
		return
	}

	// Simulate sending notification
	fmt.Printf("Sending notification: %s for event: %s\n", req.Message, req.Event)

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(map[string]string{"status": "notification sent"})
}

func healthHandler(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(map[string]string{"status": "healthy"})
}