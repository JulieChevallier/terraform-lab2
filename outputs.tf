output "container_names" {
  value = [for c in docker_container.containers : c.name]
}

output "container_ports" {
  value = [for c in docker_container.containers : c.ports[0].external]
}