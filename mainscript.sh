#!/bin/bash

echo "Choose Options"
echo "1. Create or Delete Cluster"
echo "2. Create yml"
echo "3. Deploy yml"
echo "4. Delete Deployment"

read option

case ${option} in
	1)
		 bash /home/pra9/cluster_creation.sh
		 ;;
	2)
		bash /home/pra9/deploymentcreation.sh
		;;
	3)	
		kubectl apply -f mytestdeploy.yaml
		kubectl get pods
		echo "Deployement succesful"
		;;
	4)
		echo "Enter Deployment Name"
		read deployname
		kubectl delete deployment ${deployname}
esac
