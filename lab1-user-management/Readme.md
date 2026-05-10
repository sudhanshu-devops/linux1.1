# Lab 1 — User Account Management

# Objective
Learn how to create, modify, lock, unlock, and delete Linux user
accounts the way a real Linux system administrator does it.

---

## What I Created -

- Created users with home directory and custom shell
- Set and verified passwords
- Locked and unlocked user accounts
- Modified user properties
- Renamed and deleted users safely

---

# Key Commands

| Command |                             | Purpose |

| lbs_release -a |                       |Check version|
| `useradd -m -s /bin/bash username`|    | Create user with home dir and shell |
| `passwd username`|                     | Set password for user |
| `passwd -S username`|                  | Check password status |
| `usermod -L username`|                 | Lock user account |
| `usermod -U username`|                | Unlock user account |
| `usermod -s /bin/sh username`|         | Change user shell |
| `usermod -l newname oldname`|        | Rename a user |
| `userdel username`|                    | Delete user only |
| `userdel -r username`|                 | Delete user and home directory |
| `id username`|                         | Check user details |
| `cat /etc/passwd`|                    | View all users |

---

## What I Learned

- Every user in Linux has a UID, GID, home directory and shell
- `passwd -S` output fields: username, status(P=active), date, min, max, warn, inactive
- `usermod -L` locks by adding `!` before password hash in `/etc/shadow`
- When renaming a user with `-l`, the home directory name does not change automatically
- `userdel -r` shows warnings if mail spool or home directory is missing — these are normal