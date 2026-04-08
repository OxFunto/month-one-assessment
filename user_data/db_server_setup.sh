#!/bin/bash
yum update -y
amazon-linux-extras enable postgresql14
yum install -y postgresql-server postgresql
postgresql-setup initdb
systemctl enable postgresql
systemctl start postgresql

sudo -u postgres psql -c "CREATE DATABASE techcorp;"
sudo -u postgres psql -c "CREATE USER techcorp WITH PASSWORD 'techcorp123';"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE techcorp TO techcorp;"
