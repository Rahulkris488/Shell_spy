#!/bin/bash

#Generate filename with timestamp
FILENAME="$(date +%m_%d_%y_%H-%M-%S).log"

SESSION_DIR="$HOME/sessions"

#Create session directory if not exists
mkdir -p "$SESSION_DIR"
echo "Created/using directory: $SESSION_DIR"

#Full path to log file
LOGFILE="${SESSION_DIR}/${FILENAME}"

#start script session if not already in one

if [[ -z "$LOG_SESSION_ACTIVE" ]] then
        echo "Logging to : $LOGFILE"
        export LOG_SESSION_ACTIVE=1
        exec script --quiet --flush  "$LOGFILE"
fi