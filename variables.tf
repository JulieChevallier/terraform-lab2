variable "image" {
  description = "Docker image to use"
  type        = string
  default     = "nginx:latest"
}

variable "container_memory" {
  description = "Memory limit for each container in MB"
  type        = number
  default     = 256
}

variable "privileged" {
  description = "Whether the container runs in privileged mode"
  type        = bool
  default     = false
}

variable "num_containers" {
  description = "Number of containers to spawn"
  type        = number
  default     = 1
}

variable "start_port" {
  description = "Starting port number on the host"
  type        = number
  default     = 8000
}