#!/bin/sh
# Nightly commit + push of the HA config to GitHub (called by shell_command.git_config_backup)
D="$(cd "$(dirname "$0")/.." && pwd)"
cd "$D" || exit 1
export GIT_SSH_COMMAND="ssh -i $D/.ssh/ha_git_deploy -o IdentitiesOnly=yes -o UserKnownHostsFile=$D/.ssh/known_hosts -o StrictHostKeyChecking=accept-new"
G="git -c safe.directory=* -c user.name=HomeAssistant -c user.email=ha@salvadohome.local"
$G add -A || exit 2
if ! $G diff --cached --quiet; then $G commit -q -m "Nightly snapshot $(date +%F)" || exit 3; echo COMMITTED; else echo NO_CHANGES; fi
$G push -q origin main 2>&1 || exit 4
echo PUSHED
