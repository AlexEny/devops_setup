#!/bin/bash
docker stop jenkins-latest
docker rmi jenkins/latest
docker build -t jenkins/latest .
docker stop jenkins-latest
docker rm jenkins-latest
docker run -d -p 8080:8080 -p 50000:50000 --name jenkins-latest jenkins/latest
