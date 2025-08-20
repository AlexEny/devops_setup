#!/bin/bash
docker stop ubuntu-latest
docker rm ubuntu-latest
docker rmi ubuntu
docker build -t ubuntu .
docker run -dt --name ubuntu-latest ubuntu
