package models

type PingRequest struct {
	Host     string `json:"host" binding:"required"`
	Count    int    `json:"count" binding:"required,min=1,max=100"`
	Interval int    `json:"interval" binding:"required,min=100"`
}