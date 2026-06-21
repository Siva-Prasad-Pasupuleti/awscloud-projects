#!/bin/bash


sudo dnf install -y unzip
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o awscliv2.zip
unzip awscliv2.zip
sudo ./aws/install


mkdir -p /opt/deploy

cat > /opt/deploy/deploy-war.sh <<'EOF'

set -e

BUCKET="dev-app-artifacts-108405836801"
WAR_FILE="exam-registration-system.war"
DEPLOY_DIR="/opt/wildfly/standalone/deployments"

echo "Starting deployment..."

rm -f ${DEPLOY_DIR}/${WAR_FILE}.failed
rm -f ${DEPLOY_DIR}/${WAR_FILE}.undeployed

/usr/local/bin/aws s3 cp \
s3://${BUCKET}/${WAR_FILE} \
${DEPLOY_DIR}/${WAR_FILE}

chown wildfly:wildfly \
${DEPLOY_DIR}/${WAR_FILE}

sleep 15

if [ -f "${DEPLOY_DIR}/${WAR_FILE}.deployed" ]; then
  echo "Deployment successful"
  exit 0
fi

echo "Deployment failed"
exit 1
EOF

chmod +x /opt/deploy/deploy-war.sh

