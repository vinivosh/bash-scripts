#!/bin/bash

export HOME=${HOME:-/home/vini}
export LOG_FILE="$HOME/.local/share/docker-cleanup.log"
export BIG_VOLUME_NAME="planne-stack_go-build"

export MSG="$(date --utc +%FT%T.%3NZ) [INFO    ] | Running Docker safe cleanup..."
echo "$MSG" >> "$LOG_FILE"
printf "\n%s\n\n" "$MSG"

docker container prune -f &&
docker image prune -a -f --filter "until=168h" &&
docker builder prune -f &&

export MSG="$(date --utc +%FT%T.%3NZ) [INFO    ] | Stopping stack..."
echo "$MSG" >> "$LOG_FILE"
printf "\n%s\n\n" "$MSG"

bash "$HOME/Desktop/Planne/stop.sh" &&

export MSG="$(date --utc +%FT%T.%3NZ) [INFO    ] | Deleting '$BIG_VOLUME_NAME' volume..."
echo "$MSG" >> "$LOG_FILE"
printf "\n%s\n\n" "$MSG"

docker volume rm "$BIG_VOLUME_NAME" &&

export MSG="$(date --utc +%FT%T.%3NZ) [INFO    ] | Docker cleanup completed"
echo "$MSG" >> "$LOG_FILE"
printf "\n%s\n\n" "$MSG"

exit 0