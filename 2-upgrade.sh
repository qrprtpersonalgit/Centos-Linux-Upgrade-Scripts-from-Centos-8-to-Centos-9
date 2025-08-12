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

# Install CentOS Stream 9 packages
run_command "dnf install https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/os/Packages/centos-stream-release-9.0-22.el9.noarch.rpm https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/os/Packages/centos-gpg-keys-9.0-22.el9.noarch.rpm https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/os/Packages/centos-stream-repos-9.0-22.el9.noarch.rpm -y" \
  "Installed CentOS Stream 9 release, GPG keys, and repos packages" \
  "Failed to install CentOS Stream 9 packages"

# Remove SSSD database files
run_command "rm -rf /var/lib/sss/db/*" \
  "Removed SSSD database files" \
  "Failed to remove SSSD database files"

# Perform distro-sync to CentOS Stream 9
run_command "dnf --releasever=9 --allowerasing --setopt=deltarpm=false distro-sync -y" \
  "Performed distro-sync to CentOS Stream 9" \
  "Failed to perform distro-sync to CentOS Stream 9"

# Rebuild the RPM database
run_command "rpm --rebuilddb" \
  "Rebuilt the RPM database" \
  "Failed to rebuild the RPM database"

# Checking CentOS version
run_command "hostnamectl" \
  "Success" \
  "Failed to show centOS version"

echo ">>>>>>>>>>>>>>>>>>>>>>>"
echo "Ended At >>>>>> $(date)"
echo "<<<<<<<<<<<<<<<<<<<<<<<"
