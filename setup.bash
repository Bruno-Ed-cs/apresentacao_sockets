#!/usr/bin/env bash

docker compose up -d 

s3cmd -c garage.s3cfg put garage/index.html s3://docs
s3cmd -c garage.s3cfg put garage/s3-api.pdf s3://docs

docker exec sockets-garage-1 /garage bucket website docs --allow

docker compose down
