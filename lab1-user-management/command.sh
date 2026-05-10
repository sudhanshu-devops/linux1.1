#!/bin/bash



# ── Task 1.1 — Create Users ──────────────────────

# Create basic user
sudo useradd devuser1

# Create user with home directory and bash shell
sudo useradd -m -s /bin/bash devuser2

# Create user with home directory, shell and comment
sudo useradd -m -s /bin/bash -c "Dev Engineer" devuser3

# Verify all users created
cat /etc/passwd | grep devuser

# ── Task 1.2 — Set Passwords ─────────────────────

sudo passwd devuser1
sudo passwd devuser2
sudo passwd devuser3

# Check password status for each user
sudo passwd -S devuser1
sudo passwd -S devuser2
sudo passwd -S devuser3

# ── Task 1.3 — Modify Users ──────────────────────

# Change shell
sudo usermod -s /bin/sh devuser1

# Lock account
sudo usermod -L devuser1

# Unlock account
sudo usermod -U devuser1

# Rename user
sudo usermod -l newdevuser devuser1

# Verify changes
id devuser2

# ── Task 1.4 — Delete Users ──────────────────────

# Delete user only (keep home directory)
sudo userdel devuser3

# Delete user and home directory
sudo userdel -r newdevuser

# Confirm deletions
cat /etc/passwd | grep devuser


## Task 2.1 — Create Groups

sudo groupadd developers
sudo groupadd devops
sudo groupadd readonly

# Verify groups created
cat /etc/group | grep -E "developers|devops|readonly"

# ── Task 2.2 — Assign Users to Groups ────────────

# Add user to single group
sudo usermod -aG developers devuser2

# Add user to multiple groups at once
sudo usermod -aG devops,readonly devuser2

# Check all groups of the user
groups devuser2
id devuser2

# ── Task 2.3 — Manage Group Members ──────────────

# See all members of a group
grep "^developers" /etc/group

# Remove user from a specific group
sudo gpasswd -d devuser2 readonly

# Verify removal
groups devuser2

# ── Task 2.4 — Delete Groups ─────────────────────

# Delete a group
sudo groupdel readonly

# Confirm deletion
cat /etc/group | grep readonly
