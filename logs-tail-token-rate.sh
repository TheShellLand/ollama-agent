#!/bin/bash 
# show only the token generation rates

cd "$(dirname $0)"

while true; do
        
    docker logs ollama-agent 2>&1 | grep 'tokens per second' | grep -o 'task.*' | tail -1
    bash ollama.sh ps 2>/dev/null | grep -v NAME

    sleep 5

done

