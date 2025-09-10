#!/bin/bash
# Convert user.env to VS Code-compatible .env file

echo "Converting user.env to VS Code-compatible .env file..."

# Check if user.env exists
if [ ! -f "user.env" ]; then
    echo "Error: user.env file not found!"
    exit 1
fi

# Source the user.env file to evaluate all the exports and command substitutions
source user.env

# Create .env file with actual values (VS Code format - no export, no quotes)
cat > .env << DOTENV
GITHUB_TOKEN=${GITHUB_TOKEN}
QUAY_TOKEN=${QUAY_TOKEN}
DEFAULT_QUAY_ORG=${DEFAULT_QUAY_ORG}
DEFAULT_QUAY_ORG_TOKEN=${DEFAULT_QUAY_ORG_TOKEN}
MY_GITHUB_ORG=${MY_GITHUB_ORG}
QUAY_E2E_ORGANIZATION=${QUAY_E2E_ORGANIZATION}
INTEGRATION_SERVICE_IMAGE_REPO=${INTEGRATION_SERVICE_IMAGE_REPO}
INTEGRATION_SERVICE_IMAGE_TAG=${INTEGRATION_SERVICE_IMAGE_TAG}
E2E_PAC_GITHUB_APP_ID=${E2E_PAC_GITHUB_APP_ID}
E2E_PAC_GITHUB_APP_PRIVATE_KEY=${E2E_PAC_GITHUB_APP_PRIVATE_KEY}
ENABLE_SCHEDULING_ON_MASTER_NODES=${ENABLE_SCHEDULING_ON_MASTER_NODES}
PAC_GITLAB_TOKEN=${PAC_GITLAB_TOKEN}
GITLAB_BOT_TOKEN=${GITLAB_BOT_TOKEN}
GITLAB_QE_ORG=${GITLAB_QE_ORG}
CUSTOM_DOCKER_BUILD_PIPELINE_BUNDLE=${CUSTOM_DOCKER_BUILD_PIPELINE_BUNDLE}
DOTENV

echo ".env file created successfully!"
echo "You can now use VS Code debugging with the .env file."