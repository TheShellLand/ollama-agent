#!/bin/bash 
# show only the token generation rates

cd "$(dirname $0)"

while true; do
        
    docker logs ollama-agent 2>&1 | grep -o 'n_gen.*' | tail -1
    bash ollama.sh ps 2>/dev/null | grep -v NAME

    sleep 5

done

