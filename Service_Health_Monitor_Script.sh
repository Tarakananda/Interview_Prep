#!/bin/bash

services=("nginx" "sshd" "docker")

for service in "${services[@]}"; do
  if launchctl list | grep "$service"; then
    echo "$service is running" 
  else
    echo "$service is not-running"

    echo "Attempting to restart the $service.."

    brew services restart "$service"

    if launchctl list | grep "$service"; then

      echo "$service has been restarted successfully."
    else
      echo "failed to restart the service $service. check logs..."
    fi
  fi
done
