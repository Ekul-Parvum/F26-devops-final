## Screenshots from curl tests
Screenshots from testing the application with curl can be found in ./screenshots

## How to build and run the Docker container.
For building the image:                 \
docker build -t url-shortener .         

And for running the container:          \
docker run -d --name url-shortener -p  3000:3000 url-shortener

## How to configure the Ansible inventory and any required collections.
Ansible inventory is stored in ./inventory.ini, and is just a list of ips that will have the program installed on it.

## How to execute the Ansible playbook.
Replace ~/.ssh/GCP_INTERNAL with whatever ssh key you are using: \
 ansible-playbook --private-key ~/.ssh/GCP_INTERNAL -i inventory.ini deploy.yml

## How to verify the deployed application using curl.
A simple test to see if the application is up: \
curl -i http://localhost:3000/

## How AI was used
In this project AI was mostly used as an advisor to ask clarifing questions to. Some code in the deploy.yml was written with AI.
AI code was verified by testing it. Other information from AI was verified from other sources.

## How Internet Reasources were used
In this project, some code was used from the internet, in the deploy.yml. The code is sectioned off by comments, and a link to the source is provided.