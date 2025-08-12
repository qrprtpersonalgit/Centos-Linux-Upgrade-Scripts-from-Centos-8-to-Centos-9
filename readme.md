# CentOS 8 to CentOS 9 Upgrade and Configuration

This repository contains a set of scripts designed to assist with upgrading a CentOS 8 system to CentOS 9 and configuring it for optimal operation. The scripts handle repository updates, package installations, and system configurations required for a successful upgrade and setup.

## Overview

1. **CentOS 8 to CentOS 9 Upgrade Preparation**
2. **CentOS 9 Installation and Distribution Synchronization**
3. **Post-Upgrade Configuration**

## Scripts

### 1. CentOS 8 to CentOS 9 Upgrade Preparation

**Purpose:** 
This script prepares a CentOS 8 system for an upgrade to CentOS 9 by modifying repository configurations, managing modules, and performing necessary package updates.

**Commands Included:**
- Update repository URLs to CentOS 9 vault.
- Disable and enable modules (e.g., NGINX, Node.js).
- Remove and reconfigure specific repositories (e.g., MySQL, New Relic).
- Perform system upgrade with `dnf --refresh upgrade`.

**Usage:**
1. Review and customize the script as needed.
2. Run the script on your CentOS 8 system to prepare it for the upgrade.

### 2. CentOS 9 Installation and Distribution Synchronization

**Purpose:**
This script installs CentOS 9-specific packages and synchronizes the distribution to ensure the system is properly updated to CentOS 9.

**Commands Included:**
- Install CentOS 9 repository RPM packages.
- Remove old database entries.
- Perform distribution synchronization with `dnf --releasever=9 --allowerasing --setopt=deltarpm=false distro-sync`.
- Rebuild RPM database with `rpm --rebuilddb`.

**Usage:**
1. Ensure the system is prepared and ready for CentOS 9.
2. Execute the script to install CentOS 9 packages and synchronize the system.

### 3. Post-Upgrade Configuration

**Purpose:**
This script configures additional settings and installs necessary packages after the CentOS upgrade to ensure the system meets specific requirements.

**Commands Included:**
- Update or add repository files (e.g., EPEL, Remi).
- Install and configure additional software packages (e.g., Redis, PostgreSQL, MySQL).
- Update the system and install package groups.

**Usage:**
1. Verify that the system has been upgraded to CentOS 9.
2. Run the script to configure and install additional software and perform final updates.

## Instructions

1. **Preparation:**
   - Ensure you have a backup of your system before starting the upgrade process.
   - Review and customize the scripts according to your system's requirements.

2. **Execution:**
   - Execute the scripts sequentially, starting with the preparation script, followed by the installation and synchronization script, and finally the post-upgrade configuration script.

3. **Verification:**
   - After running each script, verify that the changes were applied successfully and that the system operates as expected.

## Additional Notes

- Ensure you have administrative privileges (root access) to run these scripts.
- The scripts assume a standard CentOS environment; modifications may be necessary for custom setups.
- For any issues or questions, refer to CentOS documentation or seek support from the CentOS community.
