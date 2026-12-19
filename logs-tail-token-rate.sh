#!/bin/bash 
# show only the token generation rates

cd "$(dirname $0)"

while true; do
        
    bash ollama.sh ps 2>/dev/null | grep -v NAME
    docker logs ollama-agent 2>&1 | grep -o 'task.*' | grep 'tokens per second' | tail -25
    docker logs ollama-agent 2>&1 | grep -o 'task.*' | grep 'n_gen' | tail -25

    sleep 15

done

