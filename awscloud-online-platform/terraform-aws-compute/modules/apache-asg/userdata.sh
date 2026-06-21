#!/bin/bash


dnf install -y httpd

cat >/etc/httpd/conf.d/reverse-proxy.conf <<EOF
ProxyPreserveHost On

ProxyPass        /api http://${internal_alb_dns}/exam-registration-system/api
ProxyPassReverse /api http://${internal_alb_dns}/exam-registration-system/api
EOF

setsebool -P httpd_can_network_connect 1

systemctl enable httpd
systemctl restart httpd



mkdir -p /var/www/html

echo "<h1>AWSCloud Online</h1>" > /var/www/html/index.html

TOKEN=$(curl -X PUT http://169.254.169.254/latest/api/token -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)

echo "<p>$INSTANCE_ID</p>" >> /var/www/html/index.html
