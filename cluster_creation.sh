#!/bin/bash

echo "Please select option"
echo "1 --> Create the cluster "
echo "2 --> Delete the cluster "
read clust_Operation
case ${clust_Operation} in
	1)
		echo "You Selected Cluster Creation"
		echo "enter the clustername"
		read clust_name
		kind get clusters | grep -w ${clust_name}
		if [ $? -eq 0 ];
		then
			echo "clustername already exist"
			exit 0
		else
			kind create cluster --name ${clust_name}
			echo "cluster created with name ${clust_name}"
		fi
		;;
	2)

		echo "You Selected Cluster Creation"
                echo "enter the clustername"
                read clust_name
		kind get clusters | grep -w ${clust_name}
                if [ $? -eq 0 ];
                then
                        echo "clustername exist"
			kind delete cluster --name ${clust_name}
                        echo "${clust_name} is deleted"
                        exit 0
                else
                        echo "clustername doesnt exist"
                fi
		;;
esac
echo "Thank you"

