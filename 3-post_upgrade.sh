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

# Move epel.repo file
run_command "[ -f /etc/yum.repos.d/epel.repo.rpmnew ] && mv -f /etc/yum.repos.d/epel.repo.rpmnew /etc/yum.repos.d/epel.repo" \
  "Moved epel.repo.rpmnew to epel.repo" \
  "Failed to move epel.repo.rpmnew to epel.repo"

# Update all packages
run_command "dnf update -y" \
  "Updated all packages" \
  "Failed to update packages"

# Install Remi repository
run_command "dnf install https://rpms.remirepo.net/enterprise/remi-release-9.rpm -y" \
  "Installed Remi repository release package" \
  "Failed to install Remi repository release package"

# Enable Remi repository
run_command "dnf config-manager --set-enabled remi" \
  "Enabled Remi repository" \
  "Failed to enable Remi repository"

# Disable Redis module
run_command "dnf module disable redis -y" \
  "Disabled Redis module" \
  "Failed to disable Redis module"

# Enable Redis module from Remi repository
run_command "dnf module enable redis:remi-7.2 -y" \
  "Enabled Redis module version 7.2 from Remi repository" \
  "Failed to enable Redis module version 7.2 from Remi repository"

# Install Redis
run_command "dnf install redis -y" \
  "Installed Redis" \
  "Failed to install Redis"

# Install PostgreSQL repository
run_command "dnf install https://download.postgresql.org/pub/repos/yum/reporpms/EL-9-x86_64/pgdg-redhat-repo-latest.noarch.rpm -y" \
  "Installed PostgreSQL repository package" \
  "Failed to install PostgreSQL repository package"

# Disable PostgreSQL module
run_command "dnf -qy module disable postgresql" \
  "Disabled PostgreSQL module" \
  "Failed to disable PostgreSQL module"

# Install PostgreSQL 12
run_command "dnf install -y postgresql12" \
  "Installed PostgreSQL 12" \
  "Failed to install PostgreSQL 12"

# Install MySQL community release package for EL9
run_command "dnf install -y https://dev.mysql.com/get/mysql84-community-release-el9-1.noarch.rpm" \
  "Installed MySQL community release package for EL9" \
  "Failed to install MySQL community release package for EL9"

# Update all packages again
run_command "dnf update -y" \
  "Updated all packages again" \
  "Failed to update packages again"

# Disable MySQL service
run_command "systemctl disable mysqld" \
  "Disabled MySQL service" \
  "Failed to disable MySQL service"

# Enable NGINX module version 1.24
run_command "dnf module enable nginx:1.24 -y" \
  "Enabled NGINX module version 1.24" \
  "Failed to enable NGINX module version 1.24"

# Update all packages again
run_command "dnf update -y" \
  "Updated all packages again" \
  "Failed to update packages again"

# Install core and minimal install groups
run_command "dnf groupinstall -y \"core\" \"Minimal Install\"" \
  "Installed 'core' and 'Minimal Install' groups" \
  "Failed to install 'core' and 'Minimal Install' groups"

# Stoping the Firewall Demon
run_command "systemctl stop firewalld" \
  "Stoping the Firewall Demon Succeded"\
  "Stoping the Firewall Demon Failed"
    
# Disabling the Firewall Demon
run_command "systemctl disable firewalld" \
  "Stoping the Firewall Demon Succeded"\
  "Stoping the Firewall Demon Failed"

# Disabling the Node JS
run_command "dnf module disable nodejs -y" \
  "Disabling the Node JS Succeded"\
  "Disabling the Node JS Failed"

# Reseting the Node JS
run_command "dnf module reset nodejs -y" \
  "Reseting the Node JS Succeded"\
  "Reseting the Node JS Failed"

# Enabling the Node JS
run_command "dnf module enable  nodejs:20 -y" \
  "Enabling the Node JS Succeded"\
  "Enabling the Node JS Failed"

# Installing Node js 20
run_command dnf "module install nodejs:20/common -y" \
  "Installing Node js 20 Succeded"\
  "Installing Node js 20 Failed"

# Logging End Time
echo ">>>>>>>>>>>>>>>>>>>>>>>"
echo "Ended At >>>>>> $(date)"
echo "<<<<<<<<<<<<<<<<<<<<<<<"
