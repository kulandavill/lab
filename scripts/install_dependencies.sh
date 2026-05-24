#!/bin/bash
echo "Updating packages and installing Ruby..."
sudo apt-get update -y
sudo apt-get install -y ruby-full build-essential libpq-dev git

echo "Installing bundler..."
sudo gem install bundler

echo "Ensuring application directory exists..."
sudo mkdir -p /var/www/ruby-app
sudo chown -R ubuntu:ubuntu /var/www/ruby-app

