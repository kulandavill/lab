#!/bin/bash
cd /var/www/ruby-app

echo "Installing production gems..."
bundle install

echo "Stopping any existing Puma instances..."
sudo pkill -f puma || true

echo "Setting Environment Variables and starting Puma Server on port 80..."
# Replace these placeholder values with your actual RDS endpoints later
export DB_HOST="://amazonaws.com"
export DB_NAME="mydb"
export DB_USER="dbuser"
export DB_PASSWORD="securepassword123"

sudo -E env "PATH=$PATH" "DB_HOST=$DB_HOST" "DB_NAME=$DB_NAME" "DB_USER=$DB_USER" "DB_PASSWORD=$DB_PASSWORD" bundle exec puma -C config.ru -b tcp://0.0.0.0:80 daemonize &

