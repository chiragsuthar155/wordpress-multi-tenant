#!/bin/bash

TENANT=$1

if [ -z "$TENANT" ]; then
  echo "Usage: ./create-tenant.sh <tenant-name>"
  exit 1
fi

mkdir -p tenants/$TENANT

cat <<EOF > tenants/$TENANT/.env
WORDPRESS_DB_NAME=${TENANT}_db
WORDPRESS_DB_USER=${TENANT}_user
WORDPRESS_DB_PASSWORD=secure_pass
MYSQL_ROOT_PASSWORD=root_pass
EOF

echo "Tenant $TENANT created."
echo "Now update docker-compose.yml and nginx config manually."
