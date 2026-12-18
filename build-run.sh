#!/bin/bash 

cd "$(dirname $0)"

set -xe 

#bash build.sh
bash run.sh "$1"
bash logs-tail.sh | grep -o 'task.*'
#bash logs-tail-token-rate.sh

