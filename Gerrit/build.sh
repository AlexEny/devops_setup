#!/bin/bash
docker stop gerrit-container
docker rmi gerrit/latest
docker build -t gerrit/latest .
docker stop gerrit-container
docker rm gerrit-container
docker run -td -p 8080:8080 -p 29418:29418 --name gerrit-container gerrit/latest
