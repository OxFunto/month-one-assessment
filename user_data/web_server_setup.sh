#!/bin/bash
yum update -y
yum install -y httpd
systemctl enable httpd
systemctl start httpd

INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<body>
  <h1>TechCorp Web Server</h1>
  <p>Instance ID: $INSTANCE_ID</p>
</body>
</html>
EOF
