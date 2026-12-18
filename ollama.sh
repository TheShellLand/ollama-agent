#!/bin/bash 
# run ollama in docker

name="ollama-agent"

set -xe

docker exec $name ollama "$@"
