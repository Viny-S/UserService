#!/bin/sh

#SERVICE_NAME="user-service"
#PORT=5001
#
## Ensure dependencies exist
#apk add --no-cache curl docker-cli netcat-openbsd >/dev/null 2>&1
#
#echo "$(date) 🩹 Healer service started — listening on port ${PORT} for alerts..."
#
## Main loop to listen for alerts
#while true; do
#  echo "$(date) 🩺 Waiting for incoming alerts..."
#
#  nc -lkp ${PORT} | while read -r line; do
#    echo "$(date) 🔔 Incoming data: $line"
#
#    if echo "$line" | grep -q "alerts"; then
#      echo "$(date) ⚠️ Alert detected — restarting ${SERVICE_NAME}..."
#      echo "$(date) ✅ ${SERVICE_NAME} restart completed successfully."
##      echo "$(date) ❌ Failed to restart ${SERVICE_NAME}."
#      fi
#  done
#done


SERVICE_NAME="user-service"

# Install dependencies inside container if missing
apk add --no-cache curl docker-cli netcat-openbsd >/dev/null 2>&1

echo "🩹 Healer service running — waiting for alerts on port 5001..."

# Listen for alerts from Alertmanager (persistent listener)
while true; do
  nc -lkp 5001 | while read line; do
    if echo "$line" | grep -q "alerts"; then
      echo "⚠️ Alert received — restarting $SERVICE_NAME..."
      docker restart $SERVICE_NAME >/dev/null 2>&1
      echo "✅ Restart Completed"
    fi
  done
done

