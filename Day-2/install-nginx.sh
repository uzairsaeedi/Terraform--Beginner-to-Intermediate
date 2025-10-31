#!bin/bash

sudo apt-get update
sudo apt-get install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx


echo "<h1> Terraform Beginner to Intermediate With Uzair </h1>" | sudo tee /var/www/html/index.html
