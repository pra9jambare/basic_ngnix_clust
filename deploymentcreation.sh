#!/bin/bash

echo "Enter Deployment Name"
read deployname
echo "Enter Label Name"
read labelname
echo "Replica Count Required"
read repcount
echo "Enter Container Name"
read contname
echo "Enter Image Name"
read imgname
echo "Enter port to expose"
read portno

echo """apiVersion: apps/v1
kind: Deployment
metadata:
  name: ${deployname}
spec:
  replicas: ${repcount}
  selector:
    matchLabels:
      app: ${labelname}
  template:
    metadata:
      labels:
        app: ${labelname}
    spec:
      containers:
        - name: ${contname}
          image: ${imgname}
          ports:
            - containerPort: ${portno}
""" > mytestdeploy.yaml
cat mytestdeploy.yaml

