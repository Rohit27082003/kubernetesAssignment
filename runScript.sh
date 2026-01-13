#!/bin/bash


function check_for_image {
    imagepresent=$(docker image ls | grep my-java-app | wc -l)
    if [ "$imagepresent" -eq 0 ]; then
        echo "Image not found!"
        return 1
    else
        echo "Image found!"
        return 0
    fi
}

if check_for_image; then
    echo "Image already exists. Exiting."
else
if [ ! -f Dockerfile ]; then
    echo "Dockerfile not found!"
    exit 1
else
    docker build -t my-java-app . > /dev/null 2>&1
    if [ $? -ne 0 ]; then
        echo "Docker build failed!"
        exit 1
    else
        echo "Docker build succeeded!"  
    fi
fi
fi

kubectl apply -f AppDeployment.yml



