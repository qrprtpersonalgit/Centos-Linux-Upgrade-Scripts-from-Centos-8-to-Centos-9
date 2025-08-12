#!/bin/bash

# Function to log success messages
log_success() {
  echo "$(date) - SUCCESS: $1"
}

# Function to log error messages and exit
log_error() {
  echo "$(date) - ERROR: $1" >&2
  exit 1
}

# Function to run a command and log its success or failure
run_command() {
  local CMD="$1"
  local SUCCESS_MSG="$2"
  local ERROR_MSG="$3"

  if [ $# -ne 3 ]; then
    log_error "run_command:  Invalid number of arguments"
  fi

  eval "$CMD"
  if [ $? -eq 0 ]; then
    log_success "$SUCCESS_MSG"
  else
    log_error "$ERROR_MSG"
  fi
}

# Logging Sart Time
echo ">>>>>>>>>>>>>>>>>>>>>>>"
echo "Starting At >>> $(date)"
echo "<<<<<<<<<<<<<<<<<<<<<<<"

# Update repository URLs to vault.centos.org
run_command "sed -i s/mirror.centos.org/vault.centos.org/g /etc/yum.repos.d/*.repo" \
  "Updated repository URLs to vault.centos.org" \
  "Failed to update repository URLs to vault.centos.org"

# Uncomment base URLs in repository files
run_command "sed -i s/^#.*baseurl=http/baseurl=http/g /etc/yum.repos.d/*.repo" \
  "Uncommented base URLs in repository files" \
  "Failed to uncomment base URLs in repository files"

# Comment out mirrorlist URLs in repository files
run_command "sed -i s/^mirrorlist=http/#mirrorlist=http/g /etc/yum.repos.d/*.repo" \
  "Commented out mirrorlist URLs in repository files" \
  "Failed to comment out mirrorlist URLs in repository files"

# Update PostgreSQL repository for new GPG Keys
run_command " dnf --disablerepo=* -y install https://download.postgresql.org/pub/repos/yum/reporpms/EL-8-x86_64/pgdg-redhat-repo-latest.noarch.rpm" \
  "Updated postgresql repository" \
  "Failed to update postgresql repository"

# List available packages
run_command "dnf list -y" \
  "Listed available packages" \
  "Failed to list available packages"

# Handle NGINX module
run_command "dnf module disable nginx -y" \
  "Disabled NGINX module" \
  "Failed to disable NGINX module"

run_command "dnf module enable nginx:1.24 -y" \
  "Enabled NGINX module version 1.24" \
  "Failed to enable NGINX module version 1.24"

run_command "dnf config-manager --set-disabled nginx-stable" \
  "Disabled NGINX stable repository" \
  "Failed to disable NGINX stable repository"

# Handle NODE.JS
run_command "dnf remove nodesource-release -y" \
  "Removed NodeSource release" \
  "Failed to remove NodeSource release"

# Set module nodejs version to 18
run_command "dnf module enable nodejs:18 -y" \
  "Enabled NodeJS module version 18" \
  "Failed to set NodeJS module to 18"

# Install NodeJS version 18
run_command "dnf module install nodejs/common -y" \
  "Installed NodeJS version 18" \
  "Failed to install NodeJS version 18"

# Handle MySQL
run_command "rm -f /etc/yum.repos.d/mysql-community.repo" \
  "Removed MySQL community repository file" \
  "Failed to remove MySQL community repository file"

run_command "dnf install https://dev.mysql.com/get/mysql84-community-release-el8-1.noarch.rpm -y" \
  "Installed MySQL community release package" \
  "Failed to install MySQL community release package"

# Handle New Relic
run_command "dnf remove newrelic-infra -y" \
  "Removed New Relic infrastructure agent" \
  "Failed to remove New Relic infrastructure agent"

run_command "rm -f /etc/yum.repos.d/newrelic-infra.repo" \
  "Removed New Relic repository file" \
  "Failed to remove New Relic repository file"

# Handle PostgreSQL
run_command "dnf remove pgdg-redhat-repo postgresql -y" \
  "Removed PostgreSQL and related repositories" \
  "Failed to remove PostgreSQL and related repositories"

# Handle Redis (Remi repository)
run_command "dnf remove remi-release -y" \
  "Removed Remi repository release package" \
  "Failed to remove Remi repository release package"

run_command "dnf remove redis -y" \
  "Removed Redis" \
  "Failed to remove Redis"

run_command "dnf module reset redis -y" \
  "Reset Redis module" \
  "Failed to reset Redis module"

run_command "dnf module enable redis:6 -y" \
  "Enabled Redis module version 6" \
  "Failed to enable Redis module version 6"

# Disable other modules
run_command "dnf module disable python36 virt httpd nginx perl perl-IO-Socket-SSL perl-libwww-perl postgresql satellite-5-client -y" \
  "Disabled other specified modules" \
  "Failed to disable other specified modules"

# Refresh and upgrade the system
run_command "dnf --refresh upgrade -y" \
  "Refreshed and upgraded the system" \
  "Failed to refresh and upgrade the system"

echo ">>>>>>>>>>>>>>>>>>>>>>>"
echo "Ended At >>>>>> $(date)"
echo "<<<<<<<<<<<<<<<<<<<<<<<"
